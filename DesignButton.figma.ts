// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=2337-337
// source=TEST.drweb/DesignButton.swift
// component=DesignButton
import figma from 'figma'

const instance = figma.selectedInstance
const label = instance.findText('Label')
const title = label.type === 'TEXT' ? label.textContent : 'Label'
const variant = instance.getEnum('State', {
    Primary: '.primary',
    'Primary Disabled': '.primary',
    Secondary: '.secondary',
    'Secondary Disabled': '.secondary',
    Outline: '.outline',
})
const disabled = instance.getEnum('State', {
    Primary: '',
    'Primary Disabled': '.disabled(true)',
    Secondary: '',
    'Secondary Disabled': '.disabled(true)',
    Outline: '',
})

export default {
    example: figma.code`DesignButton(title: ${JSON.stringify(title)}, variant: ${variant}) {
    // Handle the action
}${disabled}`,
    id: 'design-button',
    imports: ['import SwiftUI'],
    metadata: { nestable: true },
}
