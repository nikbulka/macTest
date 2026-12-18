// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=2337-322
// source=TEST.drweb/CardSwitchStyle.swift
// component=CardSwitchStyle
import figma from 'figma'

const state = figma.selectedInstance.getEnum('State', {
    'On': 'true', 'Off': 'false', 'On - Disabled': 'true', 'Off - Disabled': 'false',
})
const disabled = figma.selectedInstance.getEnum('State', {
    'On': '', 'Off': '', 'On - Disabled': '.disabled(true)', 'Off - Disabled': '.disabled(true)',
})
export default {
    example: figma.code`Toggle("Label", isOn: .constant(${state}))
    .labelsHidden()
    .toggleStyle(CardSwitchStyle())${disabled}`,
    id: 'card-switch',
    imports: ['import SwiftUI'],
}
