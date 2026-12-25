# A UK traffic light: which light comes next?

NEXT = {
    "red": "red and amber",
    "red and amber": "green",
    "green": "amber",
    "amber": "red",
}


def next_light(now):
    return NEXT[now]


if __name__ == "__main__":    # only when run directly, not when a test imports it
    light = "red"
    print(light)
    for _ in range(4):
        light = next_light(light)
        print(light)
