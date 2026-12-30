<?php require __DIR__ . '/../partials/header.php'; ?>

<div class="page-header">
    <h1 class="page-title">Board</h1>
    <a href="/tickets/create" class="btn_small">+ New Ticket</a>
</div>

<p class="board-message" id="boardMessage" role="status"></p>

<div class="board">
    <?php foreach (['open' => 'Open', 'in progress' => 'In Progress', 'closed' => 'Closed'] as $status => $label): ?>
    <section class="board-column" data-status="<?= $status ?>" aria-label="<?= $label ?>">
        <h2 class="board-heading"><?= $label ?> <span class="board-count"><?= count($columns[$status]) ?></span></h2>
        <div class="board-cards">
            <?php foreach ($columns[$status] as $ticket): ?>
            <article class="board-card" draggable="true" data-priority="<?= $ticket['priority'] ?>">
                <a href="/tickets/<?= $ticket['id'] ?>" class="board-title" draggable="false"><?= htmlspecialchars($ticket['title']) ?></a>
                <div class="board-meta">
                    <span class="priority-badge priority-<?= $ticket['priority'] ?>"><?= ucfirst($ticket['priority']) ?></span>
                    <span class="board-assignee"><?= htmlspecialchars($ticket['assigned_user_name'] ?? 'Unassigned') ?></span>
                </div>
                <form method="POST" action="/tickets/<?= $ticket['id'] ?>/status">
                    <?= CSRF::field() ?>
                    <select name="status" class="info-select" aria-label="Status of <?= htmlspecialchars($ticket['title']) ?>">
                        <option value="open"        <?= $status === 'open'        ? 'selected' : '' ?>>Open</option>
                        <option value="in progress" <?= $status === 'in progress' ? 'selected' : '' ?>>In Progress</option>
                        <option value="closed"      <?= $status === 'closed'      ? 'selected' : '' ?>>Closed</option>
                    </select>
                </form>
            </article>
            <?php endforeach; ?>
        </div>
    </section>
    <?php endforeach; ?>
</div>

<?php require __DIR__ . '/../partials/footer.php'; ?>
