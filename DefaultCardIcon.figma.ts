// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=3193-31070
// source=TEST.drweb/DefaultCardIcon.swift
// component=DefaultCardIcon
import figma from 'figma'

const size = figma.selectedInstance.getEnum('Property 1', { L: '.large', m: '.medium', s: '.small' })
export default {
    example: figma.code`DefaultCardIcon(size: ${size})`,
    id: 'default-card-icon',
    imports: ['import SwiftUI'],
    metadata: { nestable: true },
}
