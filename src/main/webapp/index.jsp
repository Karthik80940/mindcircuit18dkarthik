
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IPL Auction 2027 | Players List</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #090e20;
    color: white;
}

header {
    background: linear-gradient(120deg, #101d45, #28105a);
    padding: 30px 20px;
    text-align: center;
    border-bottom: 3px solid #ffb800;
}

header h1 {
    font-size: 34px;
    color: #ffbd35;
}

header p {
    margin-top: 10px;
    color: #d0d6ec;
}

.container {
    max-width: 1250px;
    margin: auto;
    padding: 25px 15px;
}

.stats {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 15px;
    margin-bottom: 25px;
}

.stat-box {
    background: #151e38;
    padding: 20px;
    border-radius: 12px;
    text-align: center;
    border: 1px solid #303b5d;
}

.stat-box h2 {
    color: #ffbd35;
    margin-bottom: 8px;
}

.controls {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
    margin-bottom: 20px;
}

input, select {
    padding: 12px;
    background: #151e38;
    color: white;
    border: 1px solid #455276;
    border-radius: 7px;
    outline: none;
}

input {
    flex: 1;
    min-width: 180px;
}

select {
    min-width: 150px;
}

button {
    padding: 12px 18px;
    background: #ffb800;
    color: #111;
    border: none;
    border-radius: 7px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #ffcf48;
}

.table-wrapper {
    overflow-x: auto;
    background: #151e38;
    border-radius: 12px;
    border: 1px solid #303b5d;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 950px;
}

th {
    background: #202e55;
    color: #ffca49;
    padding: 16px 12px;
    text-align: left;
}

td {
    padding: 15px 12px;
    border-bottom: 1px solid #303b5d;
}

tr:hover {
    background: #202b49;
}

.player-name {
    color: #fff;
    font-weight: bold;
}

.role {
    color: #7ecbff;
}

.price {
    color: #43e69b;
    font-weight: bold;
}

.bid {
    color: #ffbd35;
    font-weight: bold;
}

.empty {
    text-align: center;
    padding: 25px;
}

footer {
    text-align: center;
    padding: 25px;
    color: #8e9ab8;
}

@media(max-width: 650px) {
    .stats {
        grid-template-columns: 1fr;
    }

    header h1 {
        font-size: 25px;
    }
}
</style>
</head>

<body>

<header>
    <h1>🏏 IPL AUCTION 2027</h1>
    <p>Player Database | Stats | Base Price | Live Bid Tracker</p>
</header>

<div class="container">

    <div class="stats">
        <div class="stat-box">
            <h2 id="totalPlayers">0</h2>
            <p>Total Players</p>
        </div>

        <div class="stat-box">
            <h2 id="totalBatsmen">0</h2>
            <p>Batsmen</p>
        </div>

        <div class="stat-box">
            <h2 id="totalBowlers">0</h2>
            <p>Bowlers</p>
        </div>
    </div>

    <div class="controls">
        <input
            type="text"
            id="search"
            placeholder="Search player name..."
            oninput="displayPlayers()"
        >

        <select id="roleFilter" onchange="displayPlayers()">
            <option value="All">All Roles</option>
            <option value="Batsman">Batsman</option>
            <option value="Bowler">Bowler</option>
            <option value="All-Rounder">All-Rounder</option>
            <option value="Wicketkeeper">Wicketkeeper</option>
        </select>

        <button onclick="addPlayer()">+ Add Player</button>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>No.</th>
                    <th>Player Name</th>
                    <th>Age</th>
                    <th>Role</th>
                    <th>Matches</th>
                    <th>Runs</th>
                    <th>Wickets</th>
                    <th>Strike Rate</th>
                    <th>Bid Opens</th>
                    <th>Highest Bid</th>
                </tr>
            </thead>

            <tbody id="playerTable"></tbody>
        </table>
    </div>

</div>

<footer>
    IPL Auction 2027 | Custom Player Management Website
</footer>

<script>

// ADD YOUR OWN PLAYER NAMES HERE
// Stats and prices below are sample/generated data.

let players = [
    {
        name: "Karthik reddy",
        age: 24,
        role: "Batsman",
        matches: 45,
        runs: 1250,
        wickets: 0,
        sr: 138.5,
        base: 50,
        highest: 50
    },
    {
        name: "anandh golla",
        age: 27,
        role: "Bowler",
        matches: 38,
        runs: 210,
        wickets: 52,
        sr: 105.2,
        base: 75,
        highest: 75
    },
    {
        name: "rajesh golla",
        age: 25,
        role: "All-Rounder",
        matches: 55,
        runs: 980,
        wickets: 35,
        sr: 145.7,
        base: 100,
        highest: 100
    },
    {
        name: "anandh",
        age: 29,
        role: "Wicketkeeper",
        matches: 60,
        runs: 1650,
        wickets: 0,
        sr: 142.3,
        base: 150,
        highest: 150
    }
];

function displayPlayers() {

    let table = document.getElementById("playerTable");
    let search = document.getElementById("search").value.toLowerCase();
    let role = document.getElementById("roleFilter").value;

    table.innerHTML = "";

    let filtered = players.filter(p =>
        p.name.toLowerCase().includes(search) &&
        (role === "All" || p.role === role)
    );

    filtered.forEach((p, index) => {

        table.innerHTML += `
            <tr>
                <td>${index + 1}</td>
                <td class="player-name">
                    ${p.name || "Name not added"}
                </td>
                <td>${p.age}</td>
                <td class="role">${p.role}</td>
                <td>${p.matches}</td>
                <td>${p.runs}</td>
                <td>${p.wickets}</td>
                <td>${p.sr}</td>
                <td class="price">₹${p.base} Lakhs</td>
                <td class="bid">₹${p.highest} Lakhs</td>
            </tr>
        `;
    });

    if (filtered.length === 0) {
        table.innerHTML =
        `<tr><td colspan="10" class="empty">
        No players found
        </td></tr>`;
    }

    document.getElementById("totalPlayers").innerText =
        players.length;

    document.getElementById("totalBatsmen").innerText =
        players.filter(p => p.role === "Batsman").length;

    document.getElementById("totalBowlers").innerText =
        players.filter(p => p.role === "Bowler").length;
}

function addPlayer() {

    let name = prompt("Enter player name:");
    if (!name || !name.trim()) return;

    let age = Number(prompt("Enter player age:"));
    if (!Number.isFinite(age) || age < 16 || age > 60) {
        alert("Enter a valid age.");
        return;
    }

    let role = prompt(
        "Enter role: Batsman, Bowler, All-Rounder, Wicketkeeper"
    );

    let roles = [
        "Batsman",
        "Bowler",
        "All-Rounder",
        "Wicketkeeper"
    ];

    if (!roles.includes(role)) {
        alert("Invalid role.");
        return;
    }

    let base = Number(prompt("Enter opening bid in Lakhs:"));

    if (!Number.isFinite(base) || base <= 0) {
        alert("Enter a valid opening bid.");
        return;
    }

    players.push({
        name: name.trim(),
        age: age,
        role: role,
        matches: Math.floor(Math.random() * 100),
        runs: Math.floor(Math.random() * 3000),
        wickets: Math.floor(Math.random() * 100),
        sr: (120 + Math.random() * 40).toFixed(2),
        base: base,
        highest: base
    });

    displayPlayers();
}

displayPlayers();

</script>

</body>
</html>
