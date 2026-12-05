class_name ParallelShot
extends ShotBehaviour

@export var lanes: Array[ShotBehaviour] = [null, null, null]
@export var spacing: float = 16.0

func process(ctx: ShotContext) -> Array[ShotContext]:
	var shots: Array[ShotContext] = []
	var count := lanes.size()
	var start := -spacing * (count - 1) / 2.0

	for shot in super.process(ctx):
		var side := shot.direction.orthogonal().normalized()

		for i in count:
			var lane_shot := shot.copy()
			lane_shot.position += side * (start + spacing * i)

			var lane := lanes[i]
			if lane == null:
				shots.append(lane_shot)
			else:
				shots.append_array(lane.process(lane_shot))
	return shots
