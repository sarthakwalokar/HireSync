<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer class="hs-footer">
    <span>HireSync Recruitment Management</span>
    <span>Smart Hiring Platform</span>
</footer>

<script>
function toggleHireSyncSidebar() {
    var sb = document.getElementById('hsSidebar');
    if (sb) {
        sb.classList.toggle('open');
    }
}

document.addEventListener('click', function (e) {
    var sb = document.getElementById('hsSidebar');
    var toggle = e.target.closest('.hs-mobile-toggle');
    if (sb && sb.classList.contains('open') && !sb.contains(e.target) && !toggle) {
        sb.classList.remove('open');
    }
});

function filterItems(inputId, itemSelector, attrSelector) {
    var input = document.getElementById(inputId);
    if (!input) return;
    var query = input.value.toLowerCase().trim();
    var items = document.querySelectorAll(itemSelector);
    items.forEach(function (item) {
        var text = (attrSelector ? item.getAttribute(attrSelector) : item.textContent) || '';
        item.style.display = text.toLowerCase().indexOf(query) !== -1 ? '' : 'none';
    });
}
</script>
