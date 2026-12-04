Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3925606A335
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=oAPxnkDn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/agARHs
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 46D9B603EE;
	Fri,  4 Dec 2026 20:48:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 46D9B603EE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413736;
	bh=C5XJ6TGA45dQ7Hnxc78cXSJLiV/JjfOQfhMGd8RE3/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=oAPxnkDnDdBj1HWWHnsq64CC1nWsj2WYnnwhnaE5OJIyu/l4cg5+v1BA5/a9nu5qn
	 FfBB8q8F6aTI0p5sCKwrukZxx7Nz+fS1+N7a2Ot4BZaJ8KD1kPrFu8F7FXbCX+RNEG
	 +rRJ1eq+6dQbFz8P1+PkR29MeAsDyFSM1uyRFymQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 61910F80735; Fri,  4 Dec 2026 20:43:03 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A5FF7F897AD;
	Fri,  4 Dec 2026 20:43:02 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2CD1AF805B3; Fri,  4 Dec 2026 12:32:04 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383922;
	b=m2cS/7K4ep8GTN3N4ztSNXNqcLAUt/FklIqbQBj0ILg0EjpU9eg8ANWwRaPu9vG2Of0o
	 A08qWQqhVwVQf4MR77OmVqI/yH/qbMAaHa9w0uk7fsZXyFkcywTlt5IIuE4JC+Kgw/BWN
	 iGBqjJbKg5fltDf7yam2nNQnFi4G0gKRRIHBSPZXg+RFW+LuMnwWpLhCx5FuR5PVOoFeN
	 H9ZNjWLCmXQjdqjacBeh+LvqfuM0vPwB7ejadiVtRYnuE2EMUZQg8iw/ZGHnQR0QuCaJr
	 YkRi61NMvlFlpF0EZcM3/ZhGCmpr44KqxidkRgQhUP/yVW1qfwvBSF3GBrlaUGwCeyw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383922;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=C5XJ6TGA45dQ7Hnxc78cXSJLiV/JjfOQfhMGd8RE3/U=;
	b=goeR5QW+g+Tt0GyJnng5m1SLZ+joHjeWMPx1QyHofMeBFYKfwsrL7SmBL3oBtqRBWFhy
	 dkAreIqHiC0/9/srautInw2gHjQXxJztefaqMAoaTaGtw01YYwn6lWMGdpJQCeMRM1UGh
	 2J8Zu5i4D01OwXG4/zm38+IRfDx4U5eeHAZfhgiaraqHI9i/oCbFh/vyj/nyQz8jj6/uj
	 bgejk3IJz5LvGSNkR/kXQ5YLGjz2sLgGcI4fHvP9XBLdbJxmUNlN9247nX68jMkQ9+1tg
	 ezZ9ZQIfj7zmF0ey+xyWbb5E6cVppLmpott/lNGWOfbAKO+PBmGqRWzEtKQFxoWqeqA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="H/agARHs";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EC043F805ED
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:32:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EC043F805ED
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=H/agARHs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BINAe1842621
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=oh3oM7KHSflWmy4EXqoPaNLcXtS
	/Km9XnooQcsX1ZaDPHX0LBmD9Ibcy+dLQGXYHS6eaDquvZdJZ+qWodyaVGuYXUoh
	gMerCSGOztgSJFgo9ljONYMMsxW8yqUlGn9eA6A9O6XUtFm+SVIrQ3TURGYo7ieO
	CQzsoTdfdYPwRyd8IN/D3VILkRv6semY4GbEWUxe5unIer55lvbtDzZ2udCf3m86
	YlO0AWNEBxZcuWRawCWrnVMEUNm2ZbE1OxiuMrr1H+IeLIvSAGGM4K3DWmHdOWhl
	2sAA1JILk/0M/0yvWnJn4VXeLzys7L0O4ymIfRdfUV1/5eAkRCCUpRjxVug==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q139b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:58 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9495c71055bso167082885a.2
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383917; x=1796988717;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=H/agARHsqWUuByAzjCz4TlUhSl/I6NZPjHJu74XkDsRtsPx6Pmmbw8vHNSaB32DSvT
         0dzs/y5qDCFnMJTZIcqh3tGcvvkRzlnsrhESWblVKFWHZeEyc/yRr0Ayxg4qxRAMygw2
         0pdqMw770goQgA4qxTwK+Vu03BVNRnFMD4LyY8yaS4m0UbkrLyiEK5XfTMtH/K2g+RSt
         35t8OxJo+wf+4stMicqb1+6ZvviO4A3pGPH629xtanRPmgwMrDjBg3NIYfXL1WZPEHo3
         x35nZMUObIgk+RJTEWWKxiTOcvsmSK2R/0Q7+YSTFUdnFSICK5XWZZKbHCdBos+8lfMJ
         DVrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383917; x=1796988717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=BkeDogM+aLdTdvrFlE8yvNGrt+vNHKTWMBVatJ/gND3HJNudh+fbICLUiQZgP8ohJP
         XhCZQf69ZwUlElo7wX4sB+kKyORuSM/vaLGchvtzUiIUd5B6WtgFT1pbqkhgueIveseU
         DY/o+KoxIOWhZawo7wv9EQww4iv2Qgu39T2IJr57Dk40k7dDtLwpr2oGnlFe7ShuW9sC
         Id1alPsUlul9CWEkg1VXMGo9+R9uBjYtGps+R2qHi32muy8nyUmrubN//2NDL5H/6yz5
         Sio12Xl2Reo5xnofi7Jq38ff15vtW0GI5yux6t8QaqAf/8hUeVREEw/8GBxuUJe3mGRF
         zW+A==
X-Forwarded-Encrypted: i=1;
 AL+hErG3pXEYta+fysqkS2jKC0QI81m2+Cn+MKRsBR5FVDIy1xen/5y/ec7aZKy+CxwOMzqyGX1V285K0gv0@alsa-project.org
X-Gm-Message-State: APuU4Z+oWFyhBqX+5Uq8BLfSOukW771ykHItr2KX1wviZtrRHZQlCjm3
	TeMKwpclcO7LdamHjf5WApqwAEvlAybF3DkJ5RoXCpwNSOJtkGLbecrOYqZ5ApgY1pAsw36LACz
	JNDMEucOc1ms+1YkarhlGZAcf3dQx4RTR/+qe/+FBAd36DCfzda4TabGe7Sknj0GW/w==
X-Gm-Gg: AZFdTZfMFCKEt+fBGUSkLPmg7S8bzf09mH3rCRLmagzA5cifeY+9y8zY1pCUDWLTkYW
	YYRbQXyy3TeHx4DRRTXxhz35419/5pajYrcvrlb7RhHoN0pbKfhlMiYXRrNlwg9dcofC6XbR9gM
	a8z+20kFe5BiGRwMRDWVOIHX8Dsp2oIxhdyZgbBJPPdcCIoP6x/K4LtFW/y/PzENc6fErPXtXRb
	/igZmLOQmB8nIBtrDiB5/jXLoVEhDBRPxQGu5fW66vdUCuyqBMliSeH920yyb90YlqixXHsll6E
	jI0n++n0fSnEvg5jN5JdN8YzFmfodHvRACsdxHvpW5bH8UOkBgB6jdUyXxU1pceW/g+dcAD0Hoo
	3ayjPggXzRj6507JJmHEPsB+mWroor9N57Yu8eLsw9H9/yi0NbYDmGr2vBzt2I7dM
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id
 af79cd13be357-94a82e19051mr255098085a.69.1796383917572;
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id
 af79cd13be357-94a82e19051mr255091985a.69.1796383916964;
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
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
Subject: [PATCH v5 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker
 protection VI feedback
Date: Fri,  4 Dec 2026 11:30:59 +0000
Message-ID: <20261204113101.1141644-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+TV2lvZw+BHb
 SKN/dvohvQVqDkU4qzPxc8l0XKCFJJtkcnm/LOVe0zgOv40gqFe1r4UcGL6YDcMKu3myHPXkjlC
 wuCbkUQJY95oqzWVjOjsjLIK1YnOacOuZiCJcF14e76716ckxPNqAszqSYaD+6IYRfY3C6GaCmt
 yq6SLSyQRDQXWQ6AN+sQLn4kmlJQ3tvaM0Flk1nfPA+7kKUWcGtImqpoZf/9RNByCncZlftfbSV
 Fw9S25QsgzEdaJPPGVc7rCSxC5vPjf2euUHUm1Rmixh/BGnqOJOWZ3WXwXs+FKGXwcEq/ddO1/R
 c0fneqiapO/ixeO9r1E5Xu9Edv8PWNKDffUzLkByU7IM59sAZy/QYaEvrXxXkWjBTmqgkTgig2I
 WsFU5OLtc1wSORwR7CI1Lr79ZaMkaqOcXoyiqmFmh73zndMxItbDHbIq7sb68/DIBcQ6Y2COtOx
 XGVAJ9MaGwtT0ki76CA==
X-Proofpoint-ORIG-GUID: 0ASR-3LxmuZJv9CrDpMeuyoEDawpbymg
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12a4ae cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+HWIpCEKiogV
 qGEJ4PdwHYGYYFvTG2owVx8wr0PRzdkXPVQwzcdqK6loOfAbl8UcqKWjBeHSQCwK9nYBebd65PY
 bHwRbSuE10gMQk75nUsIEX3F/hbYEO8=
X-Proofpoint-GUID: 0ASR-3LxmuZJv9CrDpMeuyoEDawpbymg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: QXJXSE5BFWP2FBULLV6D4MXNKPAKSG5T
X-Message-ID-Hash: QXJXSE5BFWP2FBULLV6D4MXNKPAKSG5T
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:29 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QXJXSE5BFWP2FBULLV6D4MXNKPAKSG5T/>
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

