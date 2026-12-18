// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=2337-484
// source=TEST.drweb/DesignRadioButton.swift
// component=DesignRadioButton
import figma from 'figma'

const instance = figma.selectedInstance
const state = instance.getEnum('State', {
    Unselected: '.unselected',
    Selected: '.selected',
    Mixed: '.mixed',
    'Unselected - disabled': '.unselected',
    'Selected - disabled': '.selected',
    'Mixed - disabled': '.mixed',
    'Unselected disabled': '.unselected',
    'Selected disabled': '.selected',
    'Mixed disabled': '.mixed',
})
const disabled = String(instance.getPropertyValue('State')).includes('disabled')
const hasSubtitle = instance.getEnum('Type', { Label: false, 'Title+Subtitle': true })
const title = instance.findText(hasSubtitle ? 'Title' : 'Label')
const subtitle = hasSubtitle ? instance.findText('Subtitle') : undefined
const titleArgument = JSON.stringify(title.type === 'TEXT' ? title.textContent : hasSubtitle ? 'Title' : 'Label')
const subtitleArgument = hasSubtitle
    ? ', subtitle: ' + JSON.stringify(subtitle?.type === 'TEXT' ? subtitle.textContent : 'Subtitle')
    : ''

export default {
    example: figma.code`DesignRadioButton(title: ${titleArgument}${subtitleArgument}, state: ${state}) {
    // Select this option
}${disabled ? '.disabled(true)' : ''}`,
    id: 'design-radio-button',
    imports: ['import SwiftUI'],
    metadata: { nestable: true },
}
