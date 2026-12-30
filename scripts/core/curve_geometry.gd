extends Reference

# Simplify the host's actual sight line. Never interpolate across path boundaries.
static func simplify(line, closed, shared, settings, ppi):
	var points = []
	var samples = []
	for sample in line:
		var point = Vector2(sample.x, sample.y)
		if points.empty() or point != points.back():
			points.append(point)
			samples.append(sample)
	if closed and points.size() > 1 and points.back() == points[0]:
		points.pop_back()
		samples.pop_back()
	if points.size() < 3:
		return []
	var count = points.size()
	if closed:
		points.append(points[0])
		samples.append(samples[0])
	var error = settings.get("curve_error", 1.0) / float(ppi)
	var preferred = settings.get("curve_min", 0.0) / float(ppi)
	var anchors = {0: true}
	# Keep a small loop round even at low resolution. The final arc is
	# simplified against the first point, not against a nearby extra endpoint.
	if closed:
		for i in range(1, 12):
			anchors[i * count / 12] = true
	var result = [samples[0]]
	var start = 0
	for i in range(1, points.size()):
		if i < points.size()-1 and not anchors.has(i) and not shared.has(points[i]):
			if (points[i] - points[i-1]).dot(points[i+1] - points[i]) > 0:
				continue
		_reduce(points, samples, start, i, error * error, preferred * preferred, result)
		start = i
	if closed and result.size() < 4:
		return []
	return result if result.size() < samples.size() or closed else []

# Iterative Douglas-Peucker. Prefer splits with enough space on both sides
# but never discard an out-of-tolerance sample just to meet the length goal.
static func _reduce(points, samples, start, last, limit, minimum, result):
	var pending = [last]
	while not pending.empty():
		var end = pending.pop_back()
		var a = points[start]
		var b = points[end]
		var farthest = -1
		var preferred = -1
		var largest = 0.0 if a == b else limit
		var best = limit
		for i in range(start + 1, end):
			var p = points[i]
			var nearest = a if a == b else Geometry.get_closest_point_to_segment_2d(p, a, b)
			var distance = p.distance_squared_to(nearest)
			if distance > largest:
				largest = distance
				farthest = i
			if minimum > 0 and distance > best and p.distance_squared_to(a) >= minimum and p.distance_squared_to(b) >= minimum:
				best = distance
				preferred = i
		var split = preferred if preferred >= 0 else farthest
		if split >= 0:
			pending.append(end)
			pending.append(split)
		else:
			result.append(samples[end])
			start = end
