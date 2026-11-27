Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6AC606A32F
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=PRHHTnNT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FgOdbpEA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NL6wLJRR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id F005360362;
	Wed,  2 Dec 2026 11:37:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz F005360362
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207862;
	bh=lC4UycSTxH3ItFQik2rT2rTCdFK1Ap5Cgqup3XPwx2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=PRHHTnNT03P+PFGRQ0vAZ3ypB/n7Jash/zn0MVGPT260NByn50aicXtwzYzNrcClF
	 hRyEPPVpKlaZX5t0HsmmWFbg1IwcxfVTYVHPZCaT+v9qCw1V5ePzFHq9c9d8KX9dmB
	 4FEQt43QUmpVDGYlKkywxEwX9faB6Z6HLxRPgsGI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4568EF89700; Wed,  2 Dec 2026 11:32:53 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A418CF89720;
	Wed,  2 Dec 2026 11:32:52 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1D6FCF805D9; Fri, 27 Nov 2026 16:55:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795794948;
	b=BJcsNjUjVuO5nkw6RqBq8v5wVGMWGJHBZdUf4EIldaZhT/rTzfgp+pHLpwBLuORx48a6
	 YPWFH50eyD5u3LgSgJyqvIA0L0/X9e2sVX3G8qMO8qodMGWyv9xEudiAh0fd8kbroEpyb
	 ju6mi9hjorOcowPxjVY43GtImftNOtp09BkCx/JfgYy/TS1lxfLfl1rhYpp51tUPaKcWq
	 XLqjmlLdhvgwFFStyiw6JyIKjj2Cz+Z4f2BelnxMeGHg8tgkECPp/3qOz2a6aFxt4IGew
	 32Mr7aKrCB96Ri5yDf4zvoXtLvpg9QSagSmhcsqDbYArrlESLai9U2NFXWq5FxVhxpg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795794948;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=lC4UycSTxH3ItFQik2rT2rTCdFK1Ap5Cgqup3XPwx2Y=;
	b=ZvRy6UlFx9R78pf28ohY6b9V5ZVxGTo3I04gOhV6aqPXL+xKCJqpIm5gEHahKlLmrsnW
	 QQfs9R1VA9kE+LLvHT+1iCaCbnFDPqLHaaWxZBxXQ5FwrLY3TAgs/vVbRlV71S+gvLCKx
	 gZgGLfCmJnglnPgyBGT034kFQLOfZcBcncGOmG+s96oykwJe0Sfot6xNAVXuOKMe/QeXL
	 OVAA4ZcDFCnTpIT45XIyrufMC5KH6I4A6I3kNB00gzXUmbB9Qe24Ulx9GEWZgWuPrCtFB
	 FhrT6XctX1djHbw2i9DNu8C/+YhiwVR3HNO/S5R7n+ue1HKC/Iv7GCE5tdt0+LaWZGA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=FgOdbpEA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NL6wLJRR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A6AA0F8057A
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 16:55:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A6AA0F8057A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=FgOdbpEA;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NL6wLJRR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ARFp4I23560780
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6nyF58dcnnc
	G871ju7X3tQ8ZZEDodvi/j1FoZtxjGfs=; b=FgOdbpEAl4pSbM/oCGkEbnfIitB
	55t+tnJUQD5EVgsFAXej27PiwYSRVZLuooqN61csqVFG+rMwl6WZcEmWsaO0PKPa
	+Xnc6RAjX4MuBF7oUI0iPATbsa2Bnb7VhEWuBpabAWHzZJKJl+QpeDDuwLU1lj7c
	1OG8KLvHrlQ4iPgIGUSdl8+QwWtNB4doTGsFoCRX4mRO/2l2E5z3RW85A2UotPK5
	2Yorazn/srVpTQfTcLjLOcC3aPuSubpeiFzyomCWyVwcVW5eXutTHk8A8bEn+ZBI
	2wu/OLrE0jJx/5jv9nWetzst1UHp9QJBUDykKLvAyg6p3DuI/jP03KCkYHg==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j6rf9483d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:44 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id
 956f58d0204a3-677deb12bceso12428324d50.0
        for <alsa-devel@alsa-project.org>;
 Fri, 27 Nov 2026 07:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795794944; x=1796399744;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6nyF58dcnncG871ju7X3tQ8ZZEDodvi/j1FoZtxjGfs=;
        b=NL6wLJRRE3mHVkXMLgq0aLkRBnP4x3rCo6S5YBG5B6lx9WM4QH4YNBG3Pjk8LBk6Co
         EYGWpbBmHwKDPFJ9rI5G+ZBRj5lwUlAfOfxNIRLTPkwRfuiztXb+gikiab2OrkWUEGdq
         7i6ph9UYCGGCFWJ5JrmczHYsQsmya7fs3OFnfd4eQZr6bp4E6scfamx9o6uXvyOBXNtd
         1hOE5HBV+2tkwS08iAV6ank0zYxvFUglYz9ZURyxK+R2KHS+19t+fmnHQx3m4JDM7vll
         rvocxs8SmsYs7yCEW+qMSpBA2j429Mie9b8QccMiNBJAoV2k2zuqFWtpniGt2ciH5LCq
         1Cig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795794944; x=1796399744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6nyF58dcnncG871ju7X3tQ8ZZEDodvi/j1FoZtxjGfs=;
        b=PIkLNDyM4ZOrDH8fQFv0bJdc9Ko1mYNP0gRwPif3JlT1kP250+TALDnBs0FN1C8GVT
         IBwtEzpkxbp0g8FxmlKfTMFSFTVFPpRxydNRa6JYoTifxOZZAj30505lj2jrxg3xC2XL
         4oubGZ+PW0KEGH/2W7s6MCG1q3rpR6mcfYAVthTK0cXKvEP4SOScl9hXrryf9LeEzHA5
         PjZqFkLTUQAGf/O/sofqfpmy0ZRu9cWThmtlZbTEIgpyxWwDsTQCOhzn/fPqSZJj/bTk
         EMumGp592PDOV47N4eX3kUKBqS+Yc9vOEom+aGBu1hw7IoUsKk13ema9LB6HBn+2dsIC
         ztcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGvsLRc9zi3ky+JId8fOWWTZWx7kvk8p/xXRGj/1qtLSIJlszeUFBG8v6IFW2MOUhlYZfgCAxl8jS9m@alsa-project.org
X-Gm-Message-State: APuU4Z8gfELF711bE/XVn3/xy3jNXFvmt3u25dKlMgV8qPQ9InMQ2EZc
	5HZAfmFfFMURszv6BaXDyMrzEcO94NrQ6RluvgAHIXxdNsmNEWvbJ84d0vZTPUAPCb+GniYlGL0
	IUEWBOW9pQtJ3HZHbMy7BAib7jOo9XI0e9au/ma89zuVhsoUHvlSEli6hStHzuPTLMg==
X-Gm-Gg: AZFdTZcnx0ze9DHYEQKWE04CxaHYBWVAuwKmNG/JdxppjvqiJj3iA7IPMo3PnYDksOs
	xxz6VB7ptx6R+zh5VIK7uFlflAdsKKQFQwBey8fZzhxOakxEbRCnWoektYyv6pbspEIwwg4uaQq
	ZLsv1K4aO+ElcV2q0XXW4BqFEjpmMC3wJLudXANta8fKb9yBCIIDHQp6Pp55LkrW1qdXVvK74k+
	LFBus7gCGiMYR3K57bVGpPdBJedlgOlfk42KX20daYPnhdTqgSon/UshKARgv1SUHgyLAwOFohV
	yAC5S8A3eOCK0TvNPG96Jv/DGy6N0Y2yJaOJuUvPBJcw6aPgnOj1Hk5fHGWKJDCQ/1dh7CiGjMi
	80tbG4FO3wojplxPyA40zMqUIPub1d+6I9LdDS0wr9g5zoCWuMLnwU2g2vl5HTeg5
X-Received: by 2002:a05:690e:130c:b0:674:1fdd:6116 with SMTP id
 956f58d0204a3-67df445e102mr8628425d50.100.1795794943791;
        Fri, 27 Nov 2026 07:55:43 -0800 (PST)
X-Received: by 2002:a05:690e:130c:b0:674:1fdd:6116 with SMTP id
 956f58d0204a3-67df445e102mr8628411d50.100.1795794943270;
        Fri, 27 Nov 2026 07:55:43 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm47272636f8f.10.2026.11.27.07.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 27 Nov 2026 07:55:42 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 7/7] arm64: defconfig: enable SDCA class driver and WCD9378
 codec
Date: Fri, 27 Nov 2026 15:55:20 +0000
Message-ID: <20261127155520.358909-8-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Qb2rTZNNv-j5jz-RLw2IQjMc1qw0k5UI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfX/le+vA5A0u7O
 2kdWDxCvbrI2r8pxXMN5Cz/QXbzpMl9YZb77CqcxovsIJH39fjrQPpMJ9eACJ21T9EJzV4Ny8Hx
 k4Q4tsTIoujQkg5CR6MwTp3DuHGoiiA69NBUvLTmo/X4sS7wv99wSx/IOrFlqtKml5etEfb3v7y
 nOtmPcfaHT2DvuyqF0MlhACsRUDNvcOgtTmk8qOQBmVniOy8O5q1ZOKlgW+cCr8xtoVkM+N/8J5
 mnVEZIyMeY3ZaxzlsOCgU51w8AhxLvt7vRZbQg15UBkw/0BCyTkMVtDk73oqdqSHX16w0rfxI5y
 gkZNKt1phsZ/iN5BEgxPatVLAmMqAcc9zK1FiJB8Uro+gWbxxeDFKwVPJSjQ157xgF5tIu140qH
 8xiFoDom57Mhjez26wCLNOt4WKmb2FVxjnUy4wrJJfc5JYbPbKmjewFxcMucyATQsbbUqTRx3zi
 t/9wjT+8rNs4zEw+ieg==
X-Authority-Analysis: v=2.4 cv=cpkOAF4i c=1 sm=1 tr=0 ts=6b09a800 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Lb-CJUeqFN5ILZ2-pT8A:9 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfX9AHd5PGHHQGl
 Brnw4Rjadg9xotDqwRNfUChcDGJoYPrPeWiGqrrt1MSSK3v0wo4dgLFoekwnbyudgwYZeZZBpO6
 B+ipERNuLgySTwzlJSTBbDdi5Xh6DxM=
X-Proofpoint-GUID: Qb2rTZNNv-j5jz-RLw2IQjMc1qw0k5UI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0
 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611270063
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: L6TXKRVOL4SCDEOYV7YCBGMJKV7EJLMV
X-Message-ID-Hash: L6TXKRVOL4SCDEOYV7YCBGMJKV7EJLMV
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:04 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/L6TXKRVOL4SCDEOYV7YCBGMJKV7EJLMV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Enable CONFIG_SND_SOC_SDCA, CONFIG_SND_SOC_SDCA_CLASS and
CONFIG_SND_SOC_WCD9378_SDCA so Qualcomm Glymur-based laptops such as
the Qualcomm Glymur CRD, the Lenovo ThinkPad T14s Gen 7 and the ASUS
Zenbook A16 have working headset audio out of the box.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 9c5b64f34a22..86b33019eaa0 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1184,6 +1184,8 @@ CONFIG_SND_SOC_RK3308=m
 CONFIG_SND_SOC_RK817=m
 CONFIG_SND_SOC_RT5640=m
 CONFIG_SND_SOC_RT5659=m
+CONFIG_SND_SOC_SDCA=m
+CONFIG_SND_SOC_SDCA_CLASS=m
 CONFIG_SND_SOC_SIMPLE_AMPLIFIER=m
 CONFIG_SND_SOC_SIMPLE_MUX=m
 CONFIG_SND_SOC_TAS2552=m
@@ -1194,6 +1196,7 @@ CONFIG_SND_SOC_WCD9335=m
 CONFIG_SND_SOC_WCD934X=m
 CONFIG_SND_SOC_WCD937X_SDW=m
 CONFIG_SND_SOC_WCD939X_SDW=m
+CONFIG_SND_SOC_WCD9378_SDCA=m
 CONFIG_SND_SOC_WM8524=m
 CONFIG_SND_SOC_WM8904=m
 CONFIG_SND_SOC_WM8960=m
-- 
2.53.0

