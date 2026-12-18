// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=2336-3982
// source=TEST.drweb/FeatureCard.swift
// component=FeatureCard
import figma from 'figma'

const instance = figma.selectedInstance
const title = instance.getString('Title')
const message = instance.getString('Message')
const hasSubtitle = instance.getEnum('Content', { Headline: false, 'Headline+Subtitle': true })
const showsSwitch = instance.getEnum('Switch', { yes: true, No: false })
const icon = instance.getEnum('Icon', { No: 'none', 'Left Top': 'top', Left: 'left', Right: 'right' })

const subtitle = hasSubtitle ? ', subtitle: ' + JSON.stringify(message) : ''
const accessories = {
    none: '',
    top: ', accessory: .leadingTop()',
    left: showsSwitch ? ', accessory: .leading(toggle: $isEnabled)' : ', accessory: .leading()',
    right: ', accessory: .disclosure {}',
}

export default {
    example: figma.code`FeatureCard(title: ${JSON.stringify(title)}${subtitle}${accessories[icon]})`,
    id: 'feature-card',
    imports: ['import SwiftUI'],
    metadata: { nestable: true }
}
