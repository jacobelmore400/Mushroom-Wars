if (!variable_global_exists("opponent") || global.opponent != "AI")
{
    exit;
}

if (async_load[? "id"] != ai_request_id)
{
    exit;
}

if (async_load[? "status"] < 0)
{
    show_debug_message("AI request failed.");
    ai_request_id = -1;
    ai_stage = 0;
    ai_cooldown = room_speed * 2;
    exit;
}

if (async_load[? "status"] == 0)
{
    if (async_load[? "http_status"] == 200)
    {
        var response = json_parse(async_load[? "result"]);
        var candidate_index = response.candidate_index;

        if (candidate_index >= 0 &&
            candidate_index < array_length(ai_candidates))
        {
            var candidate = ai_candidates[candidate_index];

            if (instance_exists(candidate.source) &&
                instance_exists(candidate.target))
            {
                ai_source = candidate.source;
                ai_target = candidate.target;
                ai_stage = 2;
            }
            else
            {
                ai_stage = 0;
                ai_cooldown = room_speed;
            }
        }
        else
        {
            ai_stage = 0;
            ai_cooldown = room_speed * 2;
        }
    }
    else
    {
        show_debug_message(
            "AI server returned HTTP status "
            + string(async_load[? "http_status"])
        );

        ai_stage = 0;
        ai_cooldown = room_speed * 2;
    }

    ai_request_id = -1;
}
