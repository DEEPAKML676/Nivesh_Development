package com.nivesh.util;

import java.security.Key;
import java.util.Base64;  // Import the standard Base64 class

import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;

import org.springframework.stereotype.Component;

@Component
public class EncryptDecryptServicesImpl implements IEncryptDecryptServices{
	
    private static final String ALGORITHM = "AES"; // You need to define your algorithm, for example AES
    private static final byte[] keyValue = new byte[] { 'T', 'h', 'i', 's', 'I', 's', 'A', 'S', 'e', 'c', 'r', 'e', 't', 'K', 'e', 'y' }; // Replace with your actual key

    public String encrypt(String valueToEnc) throws Exception {
        Key key = generateKey();
        Cipher c = Cipher.getInstance(ALGORITHM);
        c.init(Cipher.ENCRYPT_MODE, key);
        byte[] encValue = c.doFinal(valueToEnc.getBytes());
        String encryptedValue = Base64.getEncoder().encodeToString(encValue); // Use Base64.getEncoder() for encoding
        return encryptedValue;
    }

    public String decrypt(String encryptedValue) throws Exception {
        Key key = generateKey();
        Cipher c = Cipher.getInstance(ALGORITHM);
        c.init(Cipher.DECRYPT_MODE, key);
        byte[] decodedValue = Base64.getDecoder().decode(encryptedValue); // Use Base64.getDecoder() for decoding
        byte[] decValue = c.doFinal(decodedValue);
        String decryptedValue = new String(decValue);
        return decryptedValue;
    }

    private Key generateKey() throws Exception {
        Key key = new SecretKeySpec(keyValue, ALGORITHM);
        return key;
    }
}










//package com.nivesh.util;
//
//import java.security.Key;
//
//import javax.crypto.Cipher;
//import javax.crypto.spec.SecretKeySpec;
//
//import org.springframework.stereotype.Component;
//
//import sun.misc.BASE64Decoder;
//import sun.misc.BASE64Encoder;
//  
//@Component
//public class EncryptDecryptServicesImpl implements IEncryptDecryptServices{
//	 public  String encrypt(String valueToEnc) throws Exception {
//
//		Key key = generateKey();
//	    Cipher c = Cipher.getInstance(ALGORITHM);
//	    c.init(Cipher.ENCRYPT_MODE, key);
//	    byte[] encValue = c.doFinal(valueToEnc.getBytes());
//	    String encryptedValue = new BASE64Encoder().encode(encValue);
//		return encryptedValue;
//	 }
//
//	public  String decrypt(String encryptedValue) throws Exception{
//	    Key key = generateKey();
//	    Cipher c = Cipher.getInstance(ALGORITHM);
//	    c.init(Cipher.DECRYPT_MODE, key);
//	    byte[] decordedValue = new BASE64Decoder().decodeBuffer(encryptedValue);
//	    byte[] decValue = c.doFinal(decordedValue);
//	    String decryptedValue = new String(decValue);
//	    return decryptedValue;
//	}
//
//	private Key generateKey() throws Exception {
//	    Key key = new SecretKeySpec(keyValue, ALGORITHM);
//	    return key;
//	}	
//
//}