// Search and filter the startup gallery.
SortByColumns(
    Filter(
        Startups,
        IsBlank(txtSearch.Text) ||
            StartsWith(Name, txtSearch.Text) ||
            StartsWith(Country, txtSearch.Text),
        IsBlank(cmbDomain.Selected.Value) ||
            TechnologyDomain.Value = cmbDomain.Selected.Value,
        IsBlank(cmbStatus.Selected.Value) ||
            Status.Value = cmbStatus.Selected.Value
    ),
    "LastInteractionDate",
    SortOrder.Descending
)

