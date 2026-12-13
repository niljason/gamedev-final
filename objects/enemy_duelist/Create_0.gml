event_inherited();

max_hp = 60;
hp = max_hp;
move_index = 3

moveset = [
    {attack: {damage: 20, hits: 1}, push: 3},
    {block: 20, pull: 1,         
        statuses: [
            {
                name: "sharpen",
                value: 50,
                targets: {enemy: true, all_enemies: false, player: false},
            }
        ]
    },
    {
        pull: 1,
        statuses: [
            {
                name: "vulnerable",
                value: 2,
                targets: {enemy: false, all_enemies: false, player: true},
            }
        ],
    },
    {pull: 1, 
        statuses: [
            {
                name: "sharpen",
                value: 50,
                targets: {enemy: true, all_enemies: false, player: false},
            }
        ]
    }
];

function choose_move() {

}