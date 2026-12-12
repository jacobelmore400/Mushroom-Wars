if (async_load[? "id"] != ai_request_id)
{
    exit;
}

if (async_load[? "status"] < 0)
{
    show_debug_message("HTTP request failed.");
    ai_request_id = -1;
    exit;
}

if (async_load[? "status"] == 0)
{
    if (async_load[? "http_status"] == 200)
    {
        var response = json_parse(async_load[? "result"]);

        show_debug_message("AI chose: " + string(response.action));
    }
    else
    {
        show_debug_message(
            "Server returned HTTP status: "
            + string(async_load[? "http_status"])
        );
    }

    ai_request_id = -1;
}