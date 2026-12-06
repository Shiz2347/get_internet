function get_dialogue(_id) {
    switch (_id) {
        
        // === START OF CONVERSATION ===
        case "guard_start":
            return [
                { 
                    name: "Stranger", 
                    side: "left", // Незнакомец теперь СЛЕВА
                    spr_talk: spr_npc1_talk, 
                    spr_idle: spr_npc1_idle, 
                    text: "Hey, hold on! Haven't seen anyone around here in ages. Where did you come from?",
                    choices: [] 
                },
                { 
                    name: "MC", 
                    side: "right", // ГГ теперь СПРАВА
                    spr_talk: spr_gg_calm_talk, 
                    spr_idle: spr_gg_calm_idle, 
                    text: "I'm not really sure myself... I just followed the path and ended up here. What is this place?",
                    choices: [] 
                },
                { 
                    name: "Stranger", 
                    side: "left",
                    spr_talk: spr_npc1_talk, 
                    spr_idle: spr_npc1_idle, 
                    text: "Old ruins. It's relatively safe up here, but you shouldn't go down near the water. You're not planning to head down there, are you?",
                    choices: [
                        { label: "I am. I need to keep moving forward", next_id: "branch_down" },
                        { label: "Not yet, just looking around", next_id: "branch_look" },
                        { label: "What are you doing here yourself?", next_id: "branch_who" }
                    ]
                }
            ];

        // === BRANCH 1: GOING DOWN ===
        case "branch_down":
            return [
                { 
                    name: "MC", 
                    side: "right",
                    spr_talk: spr_gg_look_talk, 
                    spr_idle: spr_gg_look_idle, 
                    text: "I really need to go down there. I don't see any other way out anyway.",
                    choices: [] 
                },
                { 
                    name: "Stranger", 
                    side: "left",
                    spr_talk: spr_npc1_talk, 
                    spr_idle: spr_npc1_idle, 
                    text: "Stubborn... Well, it's your call. Just don't go without a proper light source, or you'll break your neck. Look around up here first.",
                    choices: [] 
                }
            ];

        // === BRANCH 2: LOOKING AROUND ===
        case "branch_look":
            return [
                { 
                    name: "MC", 
                    side: "right",
                    spr_talk: spr_gg_calm_talk, 
                    spr_idle: spr_gg_calm_idle, 
                    text: "I'm just exploring for now. It's pretty quiet around here.",
                    choices: [] 
                },
                { 
                    name: "Stranger", 
                    side: "left",
                    spr_talk: spr_npc1_talk, 
                    spr_idle: spr_npc1_idle, 
                    text: "Only at first glance. If you find any strange parts or tools, hold onto them—they might come in handy.",
                    choices: [] 
                }
            ];

        // === BRANCH 3: WHO ARE YOU ===
        case "branch_who":
            return [
                { 
                    name: "MC", 
                    side: "right",
                    spr_talk: spr_gg_look_talk, 
                    spr_idle: spr_gg_look_idle, 
                    text: "Have you been hanging around here long? You look like you've lived here forever.",
                    choices: [] 
                },
                { 
                    name: "Stranger", 
                    side: "left",
                    spr_talk: spr_npc1_talk, 
                    spr_idle: spr_npc1_idle, 
                    text: "Long enough to know every stone. If you need any advice, come talk to me—I'm not going anywhere.",
                    choices: [] 
                }
            ];
            
        default:
            return [
                { name: "???", side: "left", spr_talk: noone, spr_idle: noone, text: "Dialogue not found...", choices: [] }
            ];
    }
}
