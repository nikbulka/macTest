// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=2337-510
// source=TEST.drweb/DesignTextField.swift
// component=DesignTextField
import figma from 'figma'

const instance = figma.selectedInstance
const placeholder = instance.findText('Placeholder')
const title = placeholder.type === 'TEXT' ? placeholder.textContent : 'Placeholder'
const disabled = instance.getEnum('State', {
    Default: '',
    Disabled: '.disabled(true)',
    Active: '',
    'Active Selected': '',
    Full: '',
    'Active Full': '',
})

export default {
    example: figma.code`DesignTextField(title: ${JSON.stringify(title)}, text: $text)${disabled}`,
    id: 'design-text-field',
    imports: ['import SwiftUI'],
    metadata: { nestable: true },
}
