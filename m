Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E99160A260E
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=TzPivF6b;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fUE1YKph;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDf19jvp
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 77F8C602EE;
	Wed,  2 Dec 2026 11:34:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 77F8C602EE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207690;
	bh=tMUcj+LmioPHJ5vzn+vXQQKfOoIF1LUKFszGJrDgHfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=TzPivF6bMflmX82hCElhH81F2j4xQtyuFZNP+4/xy4Xq5vuVLk4MVUX6N2Upecz5E
	 0PT1sQ70dAAHKvhfdpETz3UrX4YFPE+nLl80hudtyKgnuJD88FIXM2bO7izoD9pBPU
	 KuElBI+4ztDypZcWjab2aeDZSQo4vLA4/aCjdLOY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C9892F80632; Wed,  2 Dec 2026 11:32:01 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4E5E4F80856;
	Wed,  2 Dec 2026 11:32:01 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A18D8F805EF; Thu, 26 Nov 2026 19:38:31 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795718310;
	b=QGxnqghClnydbyCqCWMrCMR0PSPSlpEKCEX7LfdcLzyK8uO6voAnVfzcG7Pt2NqY2CWR
	 zubgdowSZhlCenBRlM3HJPibq3P6KULPvzABm+WiLJaBTB5a946i4PUrJFQFTMZJmypyB
	 OWN92TYowYShMPH2UGQX1tNfOxx80OZp/YJp92eCYiJroNge7YmxIbTiXR67QzgdV3m8Q
	 Ajb/KpKuNvMEJJmfAr9JXDV9pPlRAp5Y5tTV1cvPpetfOm+Qrgw52lPB/HETfKkfm1ccy
	 r1+SuxS5mgDJQo+wfFrRmyqQr5UxZm5ryeNDszROu1DoYgQOHWWZIPCEro7afgAA30g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795718310;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=tMUcj+LmioPHJ5vzn+vXQQKfOoIF1LUKFszGJrDgHfg=;
	b=hJ9ZjIC9eKQQkssml5eE8QmkWodO9SEHAVET0sjCqh7RLCpL/QWQPXzM3xttJwUEd6XF
	 dgsSoeCg7FRf0qUCKuEIgOVRirK6aeniGhe607R1LYhWUSkwBjMJWsZQe3tmbjfqbRoPH
	 UEAHbLqtbIDXiqFVnNC7MT+9kj5M8l/buyAfKHBGYWdJ5EttkXpZLhPjrBL3kd3Lu8xdi
	 zpj6If6VzOeVK2/0kMu+QVL9UbKa1W7mE3EVOPhTXzSqgQWwf09qIJInUHHQknjsXPaY8
	 i8lrpmSMxncTRZ0Rg1DH/OmjsmBnX4Gq55JF3wKVOW4Q9UBJd+SJ4vMnyoSTQmlenaQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=fUE1YKph;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NDf19jvp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 03ACCF804F2
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 19:38:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 03ACCF804F2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=fUE1YKph;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NDf19jvp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AQFuJJ43750181
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rZ77rrPbpTM
	ti4JAz9Xa5Id0mArJS7dhs7MItMO1ANA=; b=fUE1YKphOZWoz+N54PNqlhiZohq
	S+3ResfSUS1JUfKlSiZuT3i9zpi9nqVy2gmjd9akn/ewSRtXKs777tLqTONWoVG1
	Tu8veF2r2LM4YzOUVgBYYIe+12gQp0ljSW1VSNzUwrlDRty6sAvaRuHMc0juOzI5
	74llgG+wyqE6cuFLkPGj60OShnUSmtJeZ7zPOQ/pNCtblgcKWHJVkt2sUd+f2MnD
	nGNmf2W2081w52M75ulPUb6t04vtSUA0Btv+EIaxkAdrCUVRT9WfbQrGGibZ8iXw
	OrJqyzOnYG09zWVojmohC7IaLbdj4V1S5IkfpVZvCRWqQgJd8NAvhRZmpKA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j662scaen-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Thu, 26 Nov 2026 18:38:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55c5caceee8so121119141cf.1
        for <alsa-devel@alsa-project.org>;
 Thu, 26 Nov 2026 10:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795718306; x=1796323106;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZ77rrPbpTMti4JAz9Xa5Id0mArJS7dhs7MItMO1ANA=;
        b=NDf19jvpI/vJrG2gtN+cJGpGryHi8kbNLKY1IJGQVfIPZfnANxrljXgoYgDk5QJkH2
         3EHJIP0qlokALa03YtmUFpzS4Bd5GWY7EUY+8BbxiDUfD08Ww9gbC3r2X3T+i6bAtDvV
         inSzVhYNAp8ChrYRhSGzATvdF+2kmgxg/oGWLVWCy6cVhbNSXszzkpzh2wKR7fyxvbgw
         UzzatYyJPV83d/AZ9j1xrDDhjqm6hCyOot3kCxDHBNhPodcKNllwbG/2AU0u221tlI6U
         I+T9IQCjsulbNJl3E/X7murCGC3DfqQSYFmDiyb8T2wYqNDzncP9wlHIDflJ4r463gw8
         K9ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795718306; x=1796323106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZ77rrPbpTMti4JAz9Xa5Id0mArJS7dhs7MItMO1ANA=;
        b=cnWHcBI3flPPhFOWSWJ0Ly5WonlEe6gegN+HaMT4nf4joaMOD3Qou9e6uMge3Kns38
         cqeXRVL8b+XzNSYX2Aox7Igcc5f78sGoQ3So37EdKVM/+4N6xsLZmPennZNTv0cTw2gN
         s15L7itzDqlimqV3mAMZiWMxMXNHbA36e7xHLQg/zBnIKo7paKxLqAP2syJFNmIjbYUP
         nymSZYtKTt70nErw6R+AZt16iNes7a6dHZO/GlNDKPJz7WrvAR2TLHpYJN3zReirZlAX
         iereVHSGPx1ITuO+TDDdkj9dHsMB4JBKvcP7w0mT9KDBfn14FmzChyeibuq3GuMK0Mpt
         FWxA==
X-Forwarded-Encrypted: i=1;
 AL+hErHcRZ0INyIqr1FTWYUOePIkhEOXOa5egtvX58eM9aTd8wdqm833qPL6TRDluTGZMwm/CJqSKm/Sw1PW@alsa-project.org
X-Gm-Message-State: APuU4Z8dS7U9v8z0PJ/ymguWPA6q8iXVX21ZZB8hqK35cguvtbAmo1QR
	kl6h2uMIG/Off7YVPPp1/mCHV0vahzovPK89+BiMEA9gWyvXInm3v09KqTfDxUaA7ZT6Hrh2J4M
	X11JAo6eKk2LCUKuyS+EP8zKHydBr24XM1rKEWxXGy4MaGXa7DNVduN0J5V+UyFEwdA==
X-Gm-Gg: AZFdTZeinDGszMVe9JtCeu1+7KKGIA60SxfQ+06U6wxF3204mlgGdrCskMPgk+bKD1c
	knx4fw0VrI5nlzkz86qfWGfZveKrQ7PPHLzqucHEh2OtY6UiySrqvepWOeFV+9360gR0VfzmcCa
	rCaDYHI3inEWuo8iQ/pHgzKalRHXi+5m2UnZanhODOtSo4zqTsHBliV+DhYE0xuud7KxHT6x31V
	IowEXr32OKdkvNxaA5lSkLkFT5DuBzInL4cav8BTEXSFby5h+W0yndigabCMAmqZNzvmeGWr6De
	l2qvm1JUv3w2OA41OBf7lkoF2YcnG/HPW5ZAIXhnK1hq8eb7hqarH5xC28vAtrggZphaYaDyaUT
	Vs4hhxnrrUv11qUSP98Hm6Nl2asotzmQ/7EZZjhNjxxQ6ZHLBtuFHs0J6TQg8CC4/
X-Received: by 2002:a05:620a:2585:b0:949:727a:44e8 with SMTP id
 af79cd13be357-949ba9e6390mr3996341285a.35.1795718305842;
        Thu, 26 Nov 2026 10:38:25 -0800 (PST)
X-Received: by 2002:a05:620a:2585:b0:949:727a:44e8 with SMTP id
 af79cd13be357-949ba9e6390mr3996336885a.35.1795718305415;
        Thu, 26 Nov 2026 10:38:25 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm239659035e9.3.2026.11.26.10.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 26 Nov 2026 10:38:24 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 5/7] arm64: dts: qcom: glymur-asus-zenbook-a16: enable WCD9378
 headset codec
Date: Thu, 26 Nov 2026 18:38:04 +0000
Message-ID: <20261126183806.172485-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b087ca2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=xQsMbUBcp26Z66NZsYQA:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: ItlOGTY1FQqSoaXnvRphkPcYpTx2e11u
X-Proofpoint-ORIG-GUID: ItlOGTY1FQqSoaXnvRphkPcYpTx2e11u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX4nomzSKJn47T
 SynQS6okZej+etRZE+uvZ9gxcvqgoRP12GsstppD0z9LZIZoL0C44TVwVNoPYOJvlcmVMG0UZ7C
 jK6xunIWYPcXrsGTa98sHOe34CsEu5PxfoyiF8bVL33NY0iC74wf9mRFZ2tYKnwsqyCJulnGkOy
 pzU59b+HXb3Kd9d+yWtDHEaDyh3ouvnf3fv26Jez6uq1ocHkycEZtfYA+PbPakfq6WHEB5RV9E7
 fDWtS4i1O5kapIW8IeJRBBGfxd0kYFjFE2LOXiOoe2h7ozugBudvQ6akSVdHIV2k37LpIjDZm8B
 H/MqD0Mq26giwScbPq45odjHOjx7wPAoAybB/qc7rtl61rghzJAlHNqIQrlO18W646+u6OZJPUg
 yr53fYUEwgfQg3+RMqdjt6j3V5gZnpNojUQinOTPNG3G+mtKs9Hgca9bN1ujV4XGGgfADkK1cr8
 OLpOi7jNh5vQlZQbzxg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI2MDA3MyBTYWx0ZWRfX5hK60uYF+8nc
 Rk5Zr0LzyaMculYiPTnRdBpPGjkz09YV1M+040h8VXx95KKm1TOAHT+rCZ1rmXtcgE2r2gACyTj
 KYRVp8SEpa3kiaHVy3fzTz4lNWwyeRc=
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
Message-ID-Hash: CR45RDM37MF7BZOX2NOVTXXLLNJTKZAF
X-Message-ID-Hash: CR45RDM37MF7BZOX2NOVTXXLLNJTKZAF
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:59 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CR45RDM37MF7BZOX2NOVTXXLLNJTKZAF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Enable the WCD9378 SDCA-compliant headset codec on SoundWire,
matching the Glymur CRD wiring.  Adds vreg_bob1_e0 as the MICBIAS
rail.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 90 ++++++++++++++++++-
 1 file changed, 89 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
index c253597b5a5a..ca035f10dc6c 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
@@ -272,7 +272,10 @@ sound {
 				"WooferRight IN", "WSA2 WSA_SPK1 OUT",
 				"TweeterRight IN", "WSA2 WSA_SPK2 OUT",
 				"VA DMIC0", "vdd-micb",
-				"VA DMIC1", "vdd-micb";
+				"VA DMIC1", "vdd-micb",
+				"IT 41 Playback", "HPHL_OUT",
+				"IT 41 Playback", "HPHR_OUT",
+				"TX SWR_INPUT1", "OT 36 Capture";
 
 		va-dai-link {
 			link-name = "VA Capture";
@@ -308,6 +311,38 @@ platform {
 				sound-dai = <&q6apm>;
 			};
 		};
+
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
 	};
 
 	wlan-connector {
@@ -351,6 +386,13 @@ m2_e_uart_ep: endpoint@0 {
 };
 
 &rpmh_vregs_b_e0 {
+	vreg_bob1_e0: bob1 {
+		regulator-name = "vreg_bob1_e0";
+		regulator-min-microvolt = <2200000>;
+		regulator-max-microvolt = <4224000>;
+		regulator-initial-mode = <RPMH_REGULATOR_MODE_AUTO>;
+	};
+
 	/* Unused */
 	vreg_l2b0: ldo2 {
 		regulator-name = "vreg_l2b0";
@@ -763,6 +805,44 @@ right_tweeter: speaker@0,1 {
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
 	gpio-reserved-ranges = <4 4>, /* EC Secure I3C */
 			       <10 2>, /* OOB UART */
@@ -920,6 +1000,14 @@ wake-n-pins {
 			bias-pull-up;
 		};
 	};
+
+	wcd_default: wcd-reset-n-active-state {
+		pins = "gpio191";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &uart14 {
-- 
2.53.0

