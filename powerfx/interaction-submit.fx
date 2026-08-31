// Create an interaction and update the master record.
Set(
    varNewInteraction,
    Patch(
        Interactions,
        Defaults(Interactions),
        {
            StartupID: varSelectedStartup.StartupID,
            InteractionDate: dpInteractionDate.SelectedDate,
            Channel: cmbChannel.Selected.Value,
            Summary: txtSummary.Text,
            CreatedByEmail: User().Email
        }
    )
);

If(
    !IsBlank(varNewInteraction),
    Patch(
        Startups,
        varSelectedStartup,
        {LastInteractionDate: dpInteractionDate.SelectedDate}
    );
    Notify("Interaction saved", NotificationType.Success),
    Notify("The interaction could not be saved", NotificationType.Error)
)

