extends Node


func vector_range_checkf(subject:Vector2, refrence:Vector2, rangebutgay:float) -> bool:
	if refrence.x+(rangebutgay*-1) <= subject.x and subject.x <= refrence.x+rangebutgay and refrence.y+(rangebutgay*-1) <= subject.y and subject.y <= refrence.y+rangebutgay:
		return true
	else:
		return false
