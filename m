Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EFC606A68A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=CHdRqvCT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gxSpMd7x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HnNbatmv
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A8ACD60301;
	Wed,  2 Dec 2026 11:34:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A8ACD60301
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207673;
	bh=/VJnDNV8XCs4wts18t0zqZDYN3NWpMTNpZx3qe2XcFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=CHdRqvCTrNsM24kDBfRZ+8ZCaEWR3co6rH+IQCBs1njhitvc0NBTJbbP3QzY3OHXv
	 7Lq+kzkuZn1ZLxxuicAGNzINB2APL1tAc2K3/X9lUZ9vtpwgYuDXm19LcBzDtGZqoF
	 QRXl2BxggElSdyeqX+iHz8mduPPJ62fHqoStuj5M=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 497CEF80792; Wed,  2 Dec 2026 11:31:55 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C8B3FF8063D;
	Wed,  2 Dec 2026 11:31:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 00F37F8051E; Thu, 26 Nov 2026 19:38:29 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795718304;
	b=V6pB34pxrzNgUkQHxm5IHxoXI7CXiqeRgE0Pe0WwmZjLa5USC7sGfKBL5pTzUg+U477T
	 +LxuZMMEwQ7VpTMxg6x9oicPjJwIq78IE8XXfhEZ7u2Q36xy80OXoImwBbNkgWT5G015E
	 ejk8UYmda23DB4cmqWYaSp0bfNTDx2oXwh4lTkc00jL5uXTtViERHb6EadIXDEQjq+pVv
	 DcjlciAlW72Gqy5IVSARhONu/HQ7/5KlJwu9ib/WtqKzSu7Z12S+E7MIy0JUbpWo+DSfA
	 xVZR5NHEMuLwlUJLNjr/rR5MscBEM5Wz4WPkV7nz51eADVbs/X8MPPTb+m9Vza++IEA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795718304;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=/VJnDNV8XCs4wts18t0zqZDYN3NWpMTNpZx3qe2XcFg=;
	b=Qa3nQhfQAH6SUIgjJl2qZA2K46i6zOh06GwtccPwOQTEFeIIgWne+W7YBq6pkxwMUHkh
	 zRku7xvqDiZ+XQNJZx3ElRCitTFFS5TYW/fbdZJKF/c2nFxzqiFF/s0MclIHf/evUGsZe
	 J5jZeFSw9sdqKVXcsfYV0qXZMO5NkLYucz3mID/lA4E0Z6kyM761DP4NYe1/Jyu25czPK
	 lWhLzQ1PVz25X+qmybGaBj2Jg9S0hgwxqt4XgHAm+ZhQqaadaJrwP8CM5gTbhLq4RrJqX
	 HnCrlus3Zjj212MizJBJ5XcYdwDSDiO2bQNqO2BwxkbhaQGmwQ5F0uT+7M3qJiJd2Gw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=gxSpMd7x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=HnNbatmv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DC3F4F804F2
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 19:38:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DC3F4F804F2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=gxSpMd7x;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=HnNbatmv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AQFuJJ33750181
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SHsUn0aTWWB
	o0eohtK1PRk4fIWyn3LhpNOhDPiOgl7I=; b=gxSpMd7xOOUubdQAcfiHFP7z1J/
	325j/+8oYEF1W84hFYpkybUL6bkBtNxo5ebc8xo7QZDR19HHpv2oMx2uWAaDWQlS
	1YuoEhbJeSIarpZdeJC4Nh1me3esj7g+PoKjaxJFxZ7Bi3++CDKMc09BaWlAG1FU
	ikdl6dhIkDdeEaf0WNxrsgGQxLpF0UOno3YMUj5laDViWIMuRx1yKHhRKSP9xtL4
	DFJIdfQFmVE+DHV973UlGAwaZjn0TH2P3UUz9Yf+bOX0gGHM0loFImU8Ks0B30l8
	HM6WYf085Fx8a0/60+RVgwywmdm9InEdtUADHKdL9/+3fSSmG1r1JgpGSBA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j662scae7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:20 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-53661e036a2so127706361cf.1
        for <alsa-devel@alsa-project.org>;
 Thu, 26 Nov 2026 10:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795718300; x=1796323100;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHsUn0aTWWBo0eohtK1PRk4fIWyn3LhpNOhDPiOgl7I=;
        b=HnNbatmvniuDYki9CfqnpoGeHn8catHgQKSLg7h85CFNQM78NUoF/F2xl8XGgA5okR
         1rVsdJn4nyqFy/IeqemoYFIvuHtjBnJpYRMN6+p5yY1VYH1JQFiRkUNhYmcrtr3LHa+n
         nOp4o+WH5D4D92Bq9vjY6cIrUZ2VrH4GU5dJNlihVDDKsh3DWvMGBYZJdZ2h8p4XnqkD
         7XFBa8IYRo/b01p+cEozsabWTt5O0wdfSGcRcCRk5dSRCL58OBgp5KPEs39RbMMwnaGp
         PF7ekmS+JPGlr7ohiSufkjqPhwHh2IGs/zZLJyIOSxezFL21sxLuvWIX3cS5REWZDqX3
         D/DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795718300; x=1796323100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHsUn0aTWWBo0eohtK1PRk4fIWyn3LhpNOhDPiOgl7I=;
        b=l/LajET7ZEygG2U5QoB2T9E+C7dpTBOItsOHitNfT5MH+kcAM+uKhaM6jMuMTOSH7g
         zwrXaX6GVi5X7sBZOQqmZE12J2dvx+zHaNIXfYeYYtmkOsqQJvbJDJFL5WPkocnzJ1ck
         uOW2syTuy4DQNiYqZAC794ARhyL3uXsCALYsaHg0pzUUwr040LuNq2JhDlI7qPUnr3Ib
         BtA9WHvdYSn5PfhtDyeHsWLJPriS0I7e1Z/PPVoI9rTz/G2KMuibtynR7MfiXRrU4QoH
         +MH6i1ODDB9w3nn6e1X4BzKTxs+pJ3/2057rV1f4muJyzKG/+shGJINmUnznl5l4AjaI
         lL9w==
X-Forwarded-Encrypted: i=1;
 AL+hErEsIP84RvJAiU4w6KjRRurWvYAuNZKqX8PHjmBcEj3eVMlkRjWS66DeOaLqf7nFvh3nci363HrnU9SJ@alsa-project.org
X-Gm-Message-State: APuU4Z9Ox2XFPb5feM3ffAWNsXKG9LToOdwS//7wyV4vuU1depKJIinb
	DDZMGnkd2fW/4fd0Mezut5Zpz7DmCr6hnt+Smm4Q6hzvkOzfv/w+ivv4/5nPC7QvdaBqmcamiWU
	eNTqr+wVL90zzXeXD8SkqbNXtDec1Qeia2j3WSNvXCDUvpDY1gbjcfAaXvZL63th5LQ==
X-Gm-Gg: AZFdTZfBfnc/8z7oWkKUe509PrqaUbDGExTVjcBxFmvj3Hb6x4G0b81iKKGCsXxDDJK
	tiTZLbIIc3lB9lmowJy4N8Sv9K7SrzD8LsaSD5IwKEGZnDVZ9wRhD1lhJGjCVvggAdH9/JD8W2w
	MymAwjfQiSazuUXg8wD0AW6Pc6y2++UvoIr4aGxxQBpA6Evz6sRtFBm8Rx3Xlr23rjLWGfmsZz3
	obxyJn2wf63QuEXIqJcgTiP5afowuUF9MSUqdKGs7310Jdf2Bbcd3uAZkGXlY78Qn34EsciJYUI
	/rb8P5rxXLBYTwDEELdhHH5EaJVlubGAbu5BZ8KAW07hBjo6a8LX2jApBObygQmzSzzwq5ZP/sU
	j+D7+LcOIdITKTjaZVkdMgMyWJe9TELVkm5EaZYmAPrAIF882UZiJ18VEUAOSZUZq
X-Received: by 2002:a05:620a:f04:b0:949:a71b:ec68 with SMTP id
 af79cd13be357-949ba823b7bmr3934217885a.3.1795718299510;
        Thu, 26 Nov 2026 10:38:19 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:949:a71b:ec68 with SMTP id
 af79cd13be357-949ba823b7bmr3934214185a.3.1795718299104;
        Thu, 26 Nov 2026 10:38:19 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm239659035e9.3.2026.11.26.10.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 26 Nov 2026 10:38:18 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 1/7] arm64: dts: qcom: glymur: add LPASS macros and RX/TX
 SoundWire
Date: Thu, 26 Nov 2026 18:38:00 +0000
Message-ID: <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b087c9c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=uy-xvz6Cr5JHlQA9vFwA:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 60YKwTxlSLvlYYCI69F8P5hfbe-r8KMe
X-Proofpoint-ORIG-GUID: 60YKwTxlSLvlYYCI69F8P5hfbe-r8KMe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX624tJrOsxSco
 A8Bl0nWwybyg401BtYOjX3N3vTNJwVzb576LP6S2kxbioaXQOjKKRRRg8aWXXgEaY+xQ6PlF9xi
 PqoPvc2Eghl9JfP7BM1YCFLLkYeOoxpRuicXbrypTk82angdi6wLUQiljdc2N562v4hFU3dNCy9
 YHYQmirMUufFkBiZ04nOrv+7mw8gGCmb3laZ3T6puolpREN5+6O4+4M2KUS1z/vh8FBKVMtJaIg
 3tiwCQUCb45SyfmKxk0YcfFmNioxj++JOrOBqFEYQsm7E/CSn5HJpy2WUup/AZvqwLw+l0lOnyn
 b/iALIOh3vRF9hggLd7jOeAwtPrQWtqoC+vp3bb7S/rPz/Zf0oFfaFaEB/qzrspDT9nOrSbDCmt
 2iI9HrjN6yA/5mxcJ1ee+P0jsizMD/pRrxoSGiQYWohIbVT52uiqQ1tRx9jxHbMRGzu+5X7f2+V
 rqAJWGK/fHg5rcvT65g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX/BYgUx+MGe+j
 ZB/YblEIk2kY/wKYBBmYiZiOkPK4rWrDF9OJNVdeY0ZeXWU2Qte2OnlPfATYc0SznJQB+YJjKkQ
 lThqU6D3Bg7JC0FgOfh9/eS4smoODAg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-26_04,2026-11-26_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501 bulkscore=0
 phishscore=0 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611260073
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: ZQSOWODAJXSXE2PJSFWCGDQBIMNBIUKE
X-Message-ID-Hash: ZQSOWODAJXSXE2PJSFWCGDQBIMNBIUKE
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:57 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZQSOWODAJXSXE2PJSFWCGDQBIMNBIUKE/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add the LPASS pieces needed to bring up analog audio on Glymur:
lpass_rxmacro and lpass_txmacro codec nodes, lpass_audiocc and
lpasscc clock controllers for the SoundWire RX/TX CGCR resets, and
the swr1 (RX) and swr2 (TX) SoundWire controllers (disabled by
default).  The swr2 port-shaping arrays describe the WCD9378 slave
topology shared by all Glymur-based laptops.  Boards enable swr1/swr2
and wire the WCD9378 codec on top.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 100 +++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 165dfa11f17f..e3bba14bf36c 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -9,6 +9,7 @@
 #include <dt-bindings/clock/qcom,glymur-gcc.h>
 #include <dt-bindings/clock/qcom,glymur-gpucc.h>
 #include <dt-bindings/clock/qcom,glymur-tcsr.h>
+#include <dt-bindings/clock/qcom,glymur-lpasscc.h>
 #include <dt-bindings/clock/qcom,glymur-videocc.h>
 #include <dt-bindings/clock/qcom,kaanapali-gxclkctl.h>
 #include <dt-bindings/clock/qcom,rpmh.h>
@@ -4669,6 +4670,73 @@ q6prmcc: clock-controller {
 			};
 		};
 
+		lpass_rxmacro: codec@6a70000 {
+			compatible = "qcom,glymur-lpass-rx-macro", "qcom,sm8550-lpass-rx-macro";
+			reg = <0 0x06a70000 0 0x1000>;
+			clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&lpass_vamacro>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+		};
+
+		swr1: soundwire@6a80000 {
+			compatible = "qcom,soundwire-v3.1.0";
+			reg = <0 0x06a80000 0 0x10000>;
+			clocks = <&lpass_rxmacro>;
+			clock-names = "iface";
+			interrupts = <GIC_SPI 155 IRQ_TYPE_LEVEL_HIGH>;
+			label = "RX";
+
+			pinctrl-0 = <&rx_swr_active>;
+			pinctrl-names = "default";
+
+			resets = <&lpass_audiocc LPASS_AUDIO_SWR_RX_CGCR>;
+			reset-names = "swr_audio_cgcr";
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
+		lpass_txmacro: codec@6a90000 {
+			compatible = "qcom,glymur-lpass-tx-macro", "qcom,sm8550-lpass-tx-macro";
+			reg = <0 0x06a90000 0 0x1000>;
+			clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&lpass_vamacro>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+		};
+
+		lpass_audiocc: clock-controller@6a94000 {
+			compatible = "qcom,glymur-lpassaudiocc";
+			reg = <0 0x06a94000 0 0x1000>;
+			#clock-cells = <1>;
+			#reset-cells = <1>;
+		};
+
+		lpasscc: clock-controller@7680000 {
+			compatible = "qcom,glymur-lpasscc";
+			reg = <0 0x07680000 0 0x10000>;
+			#clock-cells = <1>;
+			#reset-cells = <1>;
+		};
+
 		swr0: soundwire@6c80000 {
 			compatible = "qcom,soundwire-v3.1.0";
 			reg = <0x0 0x06c80000 0x0 0x10000>;
@@ -4787,6 +4855,38 @@ lpass_vamacro: codec@7660000 {
 			#sound-dai-cells = <1>;
 		};
 
+		swr2: soundwire@7630000 {
+			compatible = "qcom,soundwire-v3.1.0";
+			reg = <0 0x07630000 0 0x10000>;
+			interrupts = <GIC_SPI 761 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&lpass_txmacro>;
+			clock-names = "iface";
+			label = "TX";
+
+			resets = <&lpasscc LPASS_AUDIO_SWR_TX_CGCR>;
+			reset-names = "swr_audio_cgcr";
+
+			pinctrl-0 = <&tx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x00 0x01 0x03 0x03 0x00 0x03 0x1f 0x1f 0 0 0 0 0 0>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x01 0x02 0x00 0x00 0x00 0x00 0x0b 0 0 0 0 0 0>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00 0xff 0x00 0x00 0x0b 0 0 0 0 0 0>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff 0xff 0x00 0x00 0x00 0xff 0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0x0f 0xff 0xff 0xff 0x0f 0x0f 0x0f 0xff 0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff 0xff 0x01 0x07 0x04 0xff 0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff 0xff 0xff 0x00 0x01 0xff 0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0xff 0x01 0x00 0x01 0xff 0x03 0x02 0x02 0xff 0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-ch-mask =		/bits/ 8 <0xff 0x01 0xff 0xff 0xff 0x03 0x01 0x03 0xff 0xff 0xff 0xff 0xff 0xff>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
 		lpass_tlmm: pinctrl@7760000 {
 			compatible = "qcom,glymur-lpass-lpi-pinctrl", "qcom,sm8650-lpass-lpi-pinctrl";
 			reg = <0x0 0x07760000 0x0 0x20000>;
-- 
2.53.0

