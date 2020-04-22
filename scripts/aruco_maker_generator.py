#! /usr/bin/python3

#Script to generate a Aruco market tag
#
#

import numpy as np
import cv2, PIL
from cv2 import aruco
import matplotlib.pyplot as plt
import matplotlib as mpl
import pandas as pd


tag_size_px = 1000  
path_store_tag = "data/marker_6X6_250_1000px_id5.pdf"
id_num = 5

aruco_dict = aruco.Dictionary_get(aruco.DICT_6X6_250)

fig = plt.figure()
nx = 1 
ny = 1
#for i in range(1, nx*ny+1):
#	ax = fig.add_subplot(ny,nx,i)
#	img = aruco.drawMarker(aruco_dict, i, tag_size_px)
#	plt.imshow(img, cmap = mpl.cm.gray, interpolation="nearest")
#	ax.axis("off")

img = aruco.drawMarker(aruco_dict, id_num, tag_size_px)
plt.imshow(img, cmap = mpl.cm.gray, interpolation="nearest")

plt.savefig(path_store_tag)
plt.show()

