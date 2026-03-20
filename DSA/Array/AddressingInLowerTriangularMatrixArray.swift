//
//  AddressingInLowerTriangularMatrixArray.swift
//  DSA
//
//  Created by Abhishek Bagela on 17/01/26.
//

import Foundation

// Find the address of array[5][4] in the lower triangular matrix array, 5*5

// lower triangular means
/**
 Key Characteristics:
 
Square Matrix:

 Must have the same number of rows and columns (n x n).
 Zero Above Diagonal: All entries in the upper-right portion, beyond the main diagonal, are zero.
 Non-Zero Below Diagonal: Elements on or below the main diagonal (\(i\ge j\)) can be any value (including zero).
 
 Example (3x3):\(L=\left[\begin{matrix}4&0&0\\ 7&9&0\\ -5&3&11\end{matrix}\right]\)
 
 */
