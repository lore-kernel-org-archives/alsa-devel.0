Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE6F606A323
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=rMeFVZT5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVQvlI4h
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C9FD360789;
	Wed,  2 Dec 2026 12:02:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C9FD360789
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209367;
	bh=C5XJ6TGA45dQ7Hnxc78cXSJLiV/JjfOQfhMGd8RE3/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=rMeFVZT5Xy/ST67JAsIvAdupZkynZt8149IWJav6RRJwL8Rz4gQkxLNd52AO7IfNv
	 vwniVQa0F1LLGNyzmqeFgsA17J/WMUWqJpFcmhtDstGnZv1uMI2ypWYLxQqXwjNywV
	 6kXlfdoZk7h71Df84xWFrkolVhG8IqTIGgdTsBH8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C4BDBF89ED1; Wed,  2 Dec 2026 11:41:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C8C52F89ED8;
	Wed,  2 Dec 2026 11:41:30 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A94EDF805D2; Tue,  1 Dec 2026 13:48:57 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129325;
	b=Jmen+vrn9UCGgQZFVR3hlx5Bjyy7sNhMvUwxNfWZn9Gr8dXvt6OIbzIhD9QOqI31Ha6v
	 wQWXNTcHHj3Pj5cGzizcX6LGy1SlJ7vCXtCARuF/FAko59rSZb/3aOUUtupagZ3RTTyoB
	 AhQVspNZ/jfjBWI9LWPw+Cwv+xZXAie/RvXwBU2urik6Rsu2Hha6PNbbjGKwxa2PkZjlM
	 gYQDCmg4N1ARGxm/o9dDfWVCx4KP7930L1ojBYPZj9k7JYke4AWF92b+tj3zMln/E3M0J
	 cZyNadC1/9yuqSNAvB+dzU7OW9aTBofOtjlUrv4HDuauTf6M8c2st2MKFTJvfk8Gncw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129325;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=C5XJ6TGA45dQ7Hnxc78cXSJLiV/JjfOQfhMGd8RE3/U=;
	b=JqGdtUNY/mhPfYG6+sCGgEn22+q5cdI2ZRuUWCYF/xf9GVZ94V68tIG4M2mtfiRnDoBP
	 A2QiwqLcyJNtaSsTvID5UV9dTLm+fdaMLgvuiXsLCC/E4+Z8cJtmjka/U8kXyBlDIVJT9
	 QLZiLZzMvT+oKpHHSpKhYd3s7nKytjYeDFAeaVAG6g4xS8vXCBkuB3Ea8avULXsbw/IX6
	 MKcvn6dBkwruAieWPIDOCCgIgCSl5p4rXbFLExvg4R0QBrmOfltykgV8lhwTXFEAH3rwf
	 /uHaDCNR8d65Vy8/YgmU2cRjpC5kfajKmNOtvSmEpbiv3KpD5FJV+KlDcqu6NpWE9vQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=LVQvlI4h;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 3EDF7F8053D
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 3EDF7F8053D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=LVQvlI4h
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AsOI63716722
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=DH9vwGEvTgxxOFlNt2YsftAdRxY
	XKFtzfadFjUish9CDTo9ihjzpKO8fSu0LHPAaSpMdm2yl4AmwZF8PR5LGKJ3iY4o
	7bsGq4ip1KCnMR3n1ONLfSogPXX6KbPTFOO7n3gSAyHi2+u2ssyFagUrG4BHu5LH
	LO0RqLwskufoSCjbifDIDSARCo2Zdaq+WrU38biZdYih8iH0FYD4KvOqc3xYRAqs
	8G8QCXQwMUYimoQ/FTh8ntyjRDIz+sMYvqTXyvSQr5A+YKlzh+n2CB406kqawa2n
	T2oM93uunQQlEVR4Bqe+JNOt8ijJKKPDoX5FBwwz9dwY7V5jX+IBiBehklg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw78dym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:41 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-92134f1eb00so156157876d6.0
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129321; x=1796734121;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=LVQvlI4hv35TD3CwEeFDfLSyveHK26izMONFj6suTJO8JPjpNSF8YR+psiN8aE17cf
         YWcxGuqyBk7twQt0P7cTl1Y7HX8asQLZJy84xmkRfXxTvmpbcUj+8fUNEcS5nib9s1FB
         1ExSn7Hsbtk6bRRSyE7X93yVVtNYGEr4DNtd1Vlooj++fuRT9LOTVDA0OmRgcVsY1nln
         /JGEl829nAidGQc8DlGSNxNBniRFzW8S80dF5hDOpAhiAyJFd51vCtnMbq8tWSOi+l29
         TkNjkrqWYZMeZdyhrnJvX9Z/koZWRQzqhhLLt6EMBog8Rc/JCWOdEORiaW2ROHRdmLxI
         WXxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129321; x=1796734121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=uTFZ0t3y+aOCPCishcAIf+0oOuF6rKITc5pMU09vfo6qzw+t9K2RtiisGsDAGxfvRx
         jwMFfcCM38MPIHW8STloKgKiJelDuLf+LPmT4yDqgmxr3tTXGCVqEV2kEIhKlv5L//Ms
         0lZLYvg8YqsfHT1H51Xj66ojo2Y0tm8Nx9XG/a42OGA5mwQhDJSzKuHoOil4ZEInIt8y
         uxIoCU1jyFFgArjcbqQt98hdACZfmz3BT93Q1NWQCHazrhhR8+l2Bec8Sq4s5KLH7QuD
         edYyfs2aC8bRO7WKslUMIUCBWEDOwH1Gu83zINCHdE5saNgMacFrmfnHQUibRG+b4Tvk
         QlNA==
X-Forwarded-Encrypted: i=1;
 AL+hErGEYbrIssQ531ca2182L3ctWUMw5kPgq99UPqR268hR6tPN0nmkIPjyJW32HP+9wtWlHP6UoFRk+DVZ@alsa-project.org
X-Gm-Message-State: APuU4Z+pEFVyvXVoaxzD6Xv9qdD4OVRjRh5PTUJFPxaX2uGYfdLNiV1U
	TFQNHzH/dywLCDdMcgSHGKPRfppn9COBhBbGX4FoX6Gjv0dyP6g02mWUtVY3yLzfeSdn7On5u4+
	hy6TEj411jB3b7+aZYve7wzMR7Cvlhoux4LNfRTUmwv9xKNQsCqChi2JCQnCeFh+A8g==
X-Gm-Gg: AZFdTZdmWpRnptHf1YGSDwyUX7R8ndhtDvzJVhRxtOzClUqDG9rH931kZDEuF5qYpMg
	Xi8jALjctaiFhGzmAokGnMS9yhcjy52/toh8vG8T+7FMyOry3glq0vnLyqlHnbzN3DiXFi1FpIw
	SfToDcfma9QgsX65iJpftC5k6XysBwOpNubfwWoYU+NtrhfPnj171rsF8TYZTDjU2pLAtJdJVxB
	EGEK43CW+g+W+yxTXaSL01HB4lRuXaA+Um1kQbvG4jhaZCzydolMuF5d36QUyliXV7Eyh0DFhNk
	skw+7cbFFZNhpF2wttkS2bMyjXQO1wv0BYPbxEz2fS6BOV7HhHbFnGnMnx3Fti7R5rGWwiTUVMn
	pceNxq59B/KtPCqtv52Lz9c0o7WxZEox4E1BWQw/alpbSpJtMmAl2ToLecnG3XCoF
X-Received: by 2002:a05:620a:480e:b0:949:816f:cff3 with SMTP id
 af79cd13be357-949ba82355dmr6917196085a.5.1796129320622;
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
X-Received: by 2002:a05:620a:480e:b0:949:816f:cff3 with SMTP id
 af79cd13be357-949ba82355dmr6917192985a.5.1796129320178;
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:39 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v4 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker
 protection VI feedback
Date: Tue,  1 Dec 2026 12:47:52 +0000
Message-ID: <20261201124753.196748-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX0nZH8lQ7RofY
 t2DyRagPMqyx1Nts8hl5/6yIeNahvXHKjx76L4kL8iEDHOU/PvgEOX73+mP22m50ohiY4/LpLDX
 J2AsFh8MWkxiWNIRSyMUjT68YpHY8LMrs1Yzz4Xc5wKYW/xJBdobECZRJ2Piqs9LvMX0IeWUZpr
 /IxG1gD0DxiTecTswudY4Dc1kTDhbeooiTCYS2uUsuPWDOGBCwZ1ZpkXRVHrox21kGPlzKupfQL
 9Hry/2mzYEqbo1w8nGb6kF1xX9wse5w6+9vvxjRxGf+h6Z+sgXnnQ2bfvKlBwgT1CLSHmbX5q/t
 UIsKXUB4gLw0l2501s3FbLXZ5vhXt3pnWIlKdY/pSTQ93xDACWpE6k7E90FepLZJF/hMnSFEahs
 H3HUEZ5bKzvBYlO2cbksUXbkxIuGfgTLx6bo93gnAaBW8pMHTX0FZI3TqWUxHoT4J7MeHg67Mm2
 NdXSugrhyDP0MihFzww==
X-Proofpoint-ORIG-GUID: Nmw0_ZFNuJc_vHrKLFq5v7jPeNHqzdjI
X-Proofpoint-GUID: Nmw0_ZFNuJc_vHrKLFq5v7jPeNHqzdjI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX81nBx5uqnWiC
 aNDd8So6UZCdjLprbTWZ7Rmuku7maJ+pIy/It8u/CWgJYVsdv0OJ9JTdOBDvBjF5UnbnzMF35NC
 AW066MiHiCyhUsrqIGjfS4oApAYzy94=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ec229 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: LM5SUKQKN7CO3Z3FIVO5EJDLI2CFWXJF
X-Message-ID-Hash: LM5SUKQKN7CO3Z3FIVO5EJDLI2CFWXJF
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:00 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LM5SUKQKN7CO3Z3FIVO5EJDLI2CFWXJF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on the same WSA Playback link. One
MM1 playback open brings up both chains via the machine driver's
multi_direction_codecs flag; the SP<->SP_VI control link in the
topology handles the DSP-side pairing.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 26d6d8285e04..35419545d715 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -269,8 +269,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>,
-					    <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -928,7 +931,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -940,7 +943,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

