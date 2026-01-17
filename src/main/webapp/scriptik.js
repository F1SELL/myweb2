function getRandomElement(array) {
    const randomIndex = Math.floor(Math.random() * array.length);
    return array[randomIndex];
}

function playSoundForLatestResult() {
    const hits = ["hit-sound1", "hit-sound2", "hit-sound3"];
    const misses = ["miss-sound1", "miss-sound2", "miss-sound3"];

    const statusCells = document.querySelectorAll('#result-table td:nth-child(4)');
    if (statusCells.length === 0) {
        console.log("Нет результатов в таблице");
        return;
    }

    const latestCell = statusCells[statusCells.length - 1];
    const statusText = latestCell.textContent.trim();

    console.log("Последний результат:", statusText);

    let soundId;
    if (statusText === "Попадание") {
        soundId = getRandomElement(hits);
        console.log("Воспроизводим звук попадания");
    } else {
        soundId = getRandomElement(misses);
        console.log("Воспроизводим звук промаха");
    }

    const sound = document.getElementById(soundId);
    if (sound) {
        sound.currentTime = 0;
        sound.play().catch(e => console.log("Audio play failed:", e));
    } else {
        console.log("Звук не найден:", soundId);
    }
}

document.addEventListener('DOMContentLoaded', function() {
    playSoundForLatestResult();

    const table = document.getElementById('result-table');
    if (table) {
        const observer = new MutationObserver(function(mutations) {
            mutations.forEach(function(mutation) {
                if (mutation.type === 'childList' && mutation.addedNodes.length > 0) {
                    setTimeout(playSoundForLatestResult, 100);
                }
            });
        });

        const tbody = table.querySelector('tbody');
        if (tbody) {
            observer.observe(tbody, { childList: true });
        }
    }
});