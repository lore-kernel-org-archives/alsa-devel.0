Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49614606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=DmLg5EV4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iUycXkHi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWnX0Sy9
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BDD63602E1;
	Wed,  2 Dec 2026 11:33:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BDD63602E1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207635;
	bh=OUce8ADFjggGWCklJTMnuvJvRZfRwK7kfaPg7NOGbCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=DmLg5EV40cxfkHY/DgffuOJsDAhpORXTVXTj/a/Nlz8x/7idMyQNALGnkIr9WCuJQ
	 Ctk8GHLNGaff4VpVV+Y/x8M7MW1AA6gMZxQPKWNuRMK1YeCSXplb/ojytAPZHoQeYx
	 yqSd5OGQ7Y9IEp/VTnxY1g+5O+wSnMwmkpe6Y2WY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 14280F8062F; Wed,  2 Dec 2026 11:31:41 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AA5CDF80737;
	Wed,  2 Dec 2026 11:31:40 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8F496F8059F; Thu, 26 Nov 2026 19:38:28 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795718307;
	b=JuuGw/vV+rC2YPEnO6FLxx1ZrsELotPaqaNtInMgvWztCq67+JIdLczscOxlvGpiP/Gv
	 Z9b5opn2bDzIkrn5z3jw6OVRVBYRnv18aPKRCL+pi52fw91G2wUx1SUgWb6zCOFIIqEy3
	 29CHCU0sKF7phZoASMBIS1Bms3L/0VMXXfjikf+i1K11ilbIMWQDdRvGfNcdiYseEazwS
	 Ywtl8c952Vbi24uDBkZuMNW6IafROxR7pIzxslLWWP7xuquOVqRU6eMc3Z+83FNTWgKMy
	 xgEZsBV1gCW1HLgrgGmV6OMPZsiV69x7brH/R3sMiIjdvkKpQry2TUrCvgRaM6F0JAg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795718307;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=OUce8ADFjggGWCklJTMnuvJvRZfRwK7kfaPg7NOGbCY=;
	b=LwyaUeI8yjK35yH+zG5v2kUB34ScpeBB003R+XKYS/Gzm5WRw6R9aJHy4E/+44MMFu1w
	 c0LkBASTG2NTXYc8EdITcW4L4lHP/SRnFeyba24C7yF4gVAHPS5GmRksM/lukuCm9skoz
	 BCn9NIhZ0nSGPK0T7x9+1X2HOf8ktScv6oxkFBrj4XfXdtZJXbFz6kfYz0F+yUWD8+Bnk
	 rBAtlONA41fNKj1T5jIli+SsiCszSAnbB0+4UbVZ/G1fBL7ZkrjVkLB+X8lYnSR2MKBI1
	 dTUNgH3lI1CiPkZ+1WSCEOfhQq1vfzi3W5cMEEgF2pPcNGfTezPNMUz/LyIXJOGzMDg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=iUycXkHi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hWnX0Sy9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 34325F800AE
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 19:38:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 34325F800AE
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=iUycXkHi;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hWnX0Sy9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AQFuPBa3484678
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BfVcGVrBRqJ
	7zIMdhtS1zygXckuAwk4N3NK9IAnInWE=; b=iUycXkHiF84UIPqvgnjW2Lq5L7+
	bpqHRWR9MYTgLVVTXbo6pzYLBi25Y6rYyGloCPQ1LhtteRUQoN7ZBKvDULG5j2w4
	SDVzI7pjcmdfovfAyOrrofivFVj5BIZe79R0PT8oYO1byR4npkaSECLaMAW4xTpJ
	3sHHVZEwzloOb14lBooXk5DUEOQdMyvNDwh5E+HGchxqU7lv1+ONR1t/9jjAUoe2
	dT0yZlsAi8iyPgj6JJtMrn4eVrBSaOnxuAyg2ERxz4EZEvTZ4K+JAHHfv1wYBHWb
	iQssYxMZ26u2aOvBmEQ62WNmQ87fzzwkfQASjCEvr3qHMSqVYZN1PVqhvbg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j6ak03f0n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-946038e22f5so428220685a.0
        for <alsa-devel@alsa-project.org>;
 Thu, 26 Nov 2026 10:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795718303; x=1796323103;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfVcGVrBRqJ7zIMdhtS1zygXckuAwk4N3NK9IAnInWE=;
        b=hWnX0Sy9lb/wUkMRA8IxC8U3EqNDbLUg5VHkkLfIxOCGKY1r8aayq5Qfuyorb0Z8zc
         oZT8BuoWuz/KeK+QMgVntsptktD2VsCJoh2RYW9KrL59+nZdehBYLPsdVWWDBbP85Qbu
         O55ceqjCzw1afZBjUWJ8Mly5HviD5/IWr11m9vtulJgaaNx/++WV30Jv3Bzozn2btmVk
         de88DqT50ERl1YI3mKzP/lwO2Q8CEzk9AFSl67TeJRSQykPcr70VrtfTjh6WSFhPWLjS
         Turi83DMdKgpNrxIA/I9J/LWyfDkTbk4nslCBi57ZxYzM61yYfYr0jcK3lYWC31Jcwxp
         wpzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795718303; x=1796323103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfVcGVrBRqJ7zIMdhtS1zygXckuAwk4N3NK9IAnInWE=;
        b=ZoNd9tT5/Pqwe/PFC8tycaA2PVA+WId4JJGlpLsFtAv/sIoX8z8S0OEkyav//rhjB4
         Ljrfj2myh9V3kY3VL3p5hsHxz2j9vliqVdVHUc+WrpSip0u2teXlgx0M5T97hQgLGi3e
         MHX8TAMYOYJO6poLgya65BYiH4pzDZvZGdIGgAVqvBMKpa3zKlmpRTb0KPWW192V0zWk
         H5Qp6rP42SbAKIZa3Fwh0Sujs3P7TP/hSN2undJf2g39vSBV/T7+YBFKX81nbERcsECg
         B0J3D6A/CpMZxYcmEZQNM+PDKlCbiqgQ2oYUDpsNPYZx2qBE4KGHv+SSN2Z6oqytoC/p
         6Jvg==
X-Forwarded-Encrypted: i=1;
 AL+hErGLun9P3rK33B/7nokhnL8kOYBiutUxKgsafX4oSzvz29G07b5gGnpcfAeKiqRq9MzG/3SwRni/KwIF@alsa-project.org
X-Gm-Message-State: APuU4Z9VOxD1XSns5Smm4fDdvtQRQmzeYWiEkDiTE1UmY+0HPSrQP3Iq
	Ma2aufeiWMn9hZBNj6QD8RgPF/Pzhz2zaIjCCE6j/tfNJqJ9+k68HUJLOPTnvFFzBod0T1vvn/0
	3SDoRTkRzahGxiq+RFC2k/cUtnj3MTIHpO+PjtF04fVmfzRpgq4BFgfwarWsjgGCyvQ==
X-Gm-Gg: AZFdTZc/ePalWksLGKIglb8rLR7z4sY5VQrqd0B96N2hyd4N9zxFaRt0ddYQ/Kx4yTj
	V4wGG+rh2oFL+KBbqToe77mrDOQd8/CnwZtUrZUrwaDcJyQWjvReZOb9apesW2KJnLUnvXKudQx
	97ShCE18XxFmzAY5SdEfi5uuy0Jm7jhVPwONTPjm3XrL5iakDegGgz9AjlFewNVox5SXH9sjNDh
	/oob1AT49Cy6M6e4m2tkoWPuUkIsWILag8BsjNLexLt65pCFJwPsiR2D50mUstlS+GOr/JUlpsC
	Hzg7IctF++iZNUpp1BhQrbTcflUXomUB3lIHj5az0oi6WoYqff8ooi+wTxemOY0o84t0yMAtQNj
	3wGMMz3vEVMDZVDT0Bc7HT2fspqVwVUIEaNvir2rL/iUOP0hsjsmxKoXKStHNYDh0
X-Received: by 2002:a05:620a:19a3:b0:949:7acd:3c37 with SMTP id
 af79cd13be357-949bab678bemr3935502385a.66.1795718303200;
        Thu, 26 Nov 2026 10:38:23 -0800 (PST)
X-Received: by 2002:a05:620a:19a3:b0:949:7acd:3c37 with SMTP id
 af79cd13be357-949bab678bemr3935499885a.66.1795718302848;
        Thu, 26 Nov 2026 10:38:22 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm239659035e9.3.2026.11.26.10.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 26 Nov 2026 10:38:22 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 3/7] arm64: dts: qcom: mahua-t14s: enable WCD9378 headset
 codec
Date: Thu, 26 Nov 2026 18:38:02 +0000
Message-ID: <20261126183806.172485-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=T4oZ3PKQ c=1 sm=1 tr=0 ts=6b087c9f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=M8yDIIM4nUrurVDekmcA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: nh1BzUDal3j4Zt8Os1hgOv3mx8V8_R2l
X-Proofpoint-GUID: nh1BzUDal3j4Zt8Os1hgOv3mx8V8_R2l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX3/W3g5X3214t
 wSwEZ0jOF+d8WhPnTax7MzfoTIW7n2Vj0RZXeUQ0mVH/5l2z4tJ5gVU0s7UQD7DcSxwwhbj2g/7
 UXXvgk1HHD8ryXvAGpTY4qJ2xpdP7HmiyRZtn+xXd6uGKBxCqGRRbXN0Iz+C0M/g030QKowKL3q
 sZ3VoFXe56HdJp7BAp2aPiqisfKwYEbeDI3isEOFKsVYyWbGPEtRZvjmOe/xg1WpJG7IpS792o4
 uvr7oBPm6m+qWzCSoTgufyIZGeHNlAgunASi2mzRzRKRJmHxzviluwr3/ZcOOBxEyY/Xf0iWi/s
 rJfAswF8v6tlEuue/3Zht9B4xkUs1PU/iQ9/PUqmvHKBTiVcLc9NSe9lf7rEGSp3qregDhfFvbK
 xTjiCE4uoQJEjU/C3OMihs8q1gbp9n6ZgSQTQC+PtOyhpEUvuSfGRNBMJSQ6wolAtj+UGufdSzf
 MHo12kDUrwuiSPCohdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX2uWc1ijFttkr
 dKS9+7FPOvde86qqiOROYzAaRDk00sitT/vDrZpItnUlBbPw+EZEXZXTKNh7Qo2KE3Y7OCCQkkg
 MYhxnEWlTTj0i8Z/lwUptr+Ufjs4DyU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-26_04,2026-11-26_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611260073
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: DQ4HHNJSG4OVZYSQKMRTHOZ2OW5W2CSZ
X-Message-ID-Hash: DQ4HHNJSG4OVZYSQKMRTHOZ2OW5W2CSZ
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:47 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DQ4HHNJSG4OVZYSQKMRTHOZ2OW5W2CSZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Enable the WCD9378 SDCA-compliant headset codec on SoundWire,
matching the Glymur CRD wiring.  swr2 is the SDCA primary and swr1
is a DATA-only multi-master dependent (lanes 2/3); the WCD Playback
and WCD Capture DAI links run through the LPASS RX/TX macros.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 83 ++++++++++++++++++-
 1 file changed, 82 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index bad49ba5443f..84be12c07f6b 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -254,7 +254,10 @@ sound {
 		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
 				"SpkrRight IN", "WSA WSA_SPK2 OUT",
 				"VA DMIC0", "vdd-micb",
-				"VA DMIC1", "vdd-micb";
+				"VA DMIC1", "vdd-micb",
+				"IT 41 Playback", "HPHL_OUT",
+				"IT 41 Playback", "HPHR_OUT",
+				"TX SWR_INPUT1", "OT 36 Capture";
 
 		wsa-dai-link {
 			link-name = "WSA Playback";
@@ -273,6 +276,38 @@ platform {
 			};
 		};
 
+		wcd-playback-dai-link {
+			link-name = "WCD Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
+			};
+
+			codec {
+				sound-dai = <&wcd9378c 0>, <&swr2 0>, <&lpass_rxmacro 0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wcd-capture-dai-link {
+			link-name = "WCD Capture";
+
+			cpu {
+				sound-dai = <&q6apmbedai TX_CODEC_DMA_TX_3>;
+			};
+
+			codec {
+				sound-dai = <&wcd9378c 18>, <&swr2 1>, <&lpass_txmacro 0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
 		va-dai-link {
 			link-name = "VA Capture";
 
@@ -760,6 +795,44 @@ right_spkr: speaker@0,1 {
 	};
 };
 
+/* WCD9378 multi-master: swr2 primary + swr1 dependent (DATA lanes 2/3). */
+&swr1 {
+	qcom,multi-master-mode = "dependent";
+	qcom,multi-master-peer = <&swr2 0>;
+	num-lanes = <2>;
+
+	status = "okay";
+};
+
+&swr2 {
+	qcom,multi-master-mode = "primary";
+	qcom,multi-master-peer = <&swr1 5>;
+	num-lanes = <2>;
+
+	status = "okay";
+
+	wcd9378c: codec@3,0 {
+		compatible = "sdw20217011000";
+		reg = <0 3>;
+
+		pinctrl-names = "default";
+		pinctrl-0 = <&wcd_default>;
+
+		qcom,sdca-compliant;
+
+		qcom,port-mapping = <2 2 3 4 5 6 7 8>;
+
+		reset-gpios = <&tlmm 191 GPIO_ACTIVE_LOW>;
+
+		vdd-buck-supply = <&vreg_l15b0>;
+		vdd-rxtx-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
+		vdd-mic-bias-supply = <&vreg_bob1_e0>;
+
+		#sound-dai-cells = <1>;
+	};
+};
+
 &tlmm {
 	gpio-reserved-ranges = <4 4>,   /* EC TZ Secure I3C */
 			       <10 2>,  /* OOB UART */
@@ -881,6 +954,14 @@ tpad_default: tpad-default-state {
 		bias-disable;
 	};
 
+	wcd_default: wcd-reset-n-active-state {
+		pins = "gpio191";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+		output-low;
+	};
+
 	wcn_wlan_bt_en: wcn-wlan-bt-en-state {
 		pins = "gpio116", "gpio117";
 		function = "gpio";
-- 
2.53.0

