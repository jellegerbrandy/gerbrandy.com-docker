from zope.component import adapts
from zope.interface import implements
from archetypes.schemaextender.interfaces import ISchemaExtender
from Products.Archetypes.public import ImageWidget
from Products.ATContentTypes.interface import IATDocument

from Products.Archetypes.public import ImageField
from archetypes.schemaextender.field import ExtensionField
from Products.Five import BrowserView
from Products.Archetypes.atapi import AnnotationStorage


class MyImageField(ExtensionField, ImageField):
    """A trivial field."""


class PageExtender(object):
    adapts(IATDocument)
    implements(ISchemaExtender)

    fields = [
        MyImageField("image",
            storage = AnnotationStorage(),
            languageIndependent=True,
            sizes= {'large'   : (768, 768),
                    'preview' : (400, 400),
                    'mini'    : (200, 200),
                    'thumb'   : (128, 128),
                    'tile'    :  (64, 64),
                    'icon'    :  (32, 32),
                    'listing' :  (16, 16),
                   },
            widget = ImageWidget(
            label="Specify an image for the this portfolio item. It will be shown in list view.")),
            ]

    def __init__(self, context):
        self.context = context

    def getFields(self):
        return self.fields


class ImageMini(BrowserView):

    def __call__(self):
        field = self.context.Schema()['image']
        image_object = field.getScale(self.context, 'mini')
        if not image_object:
            return 'No image'
#        import pdb; pdb.set_trace()

        expire_time = ((60*60) * 24) * 30  # 1 month
        self.request.response.setHeader('Content-Type', image_object.content_type)
        self.request.response.setHeader('Cache-Control','max-age=%s' % expire_time)
        return image_object.data

