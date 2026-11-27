Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42554606A336
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=nlkidbPm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dTXtzdZy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJhP/bK7
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B47D56039C;
	Wed,  2 Dec 2026 11:37:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B47D56039C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207878;
	bh=3KKt0l8655rJ2yLN3GaWuDalyvmcKsML0BESzCecOF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=nlkidbPmcu+0HGCISByaQ9+5Qxnv0U2IWlBAZ45Aie5JZ7pibHxldvfXloZTuz3TD
	 ygMwucVLz4i2vKIMJW3+AsVohD0NVnA4qUvRUzguZmGM9/glpbNtNxxIlJpQvEqVqr
	 CaNPw3lxiLD1VUOkGkl58Y9f5h5HKuuqqTYVEoJI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AC4BBF8971A; Wed,  2 Dec 2026 11:33:01 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 108FAF8972D;
	Wed,  2 Dec 2026 11:33:00 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2ABA4F805C3; Fri, 27 Nov 2026 16:55:50 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795794944;
	b=p0397v0sO1695NGRGuT3yC/N6MyjLW7zTxM8zousghy/2ZH7f25tI8tBRZciOI9T8yMr
	 ne7VWbzyZ5VIOt1qQKc+qTYyvQp+Fn/WzCD9nS1OGbCxQJ4wBb2B/kLhLaC0EwYKSLBNw
	 t9QuEoAg5JmeB+ddvRurGmbMbKqY24EKWCv7k94qdOGP+6A5tYQrelj3bWKexCB0PRhQL
	 t8lyuGt7DnWf/2Qwaa1hAHy1OeSP6O25rdKH2uxtpwSEDWeELXtE6ipucXz+TMcj/m3A3
	 6bOXUvyGbUw8g+UUHsXt4CqZO2O5i1fxOUakPqykjId8t1vxrdqdwbZ4edEqSFmC8jg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795794944;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=3KKt0l8655rJ2yLN3GaWuDalyvmcKsML0BESzCecOF8=;
	b=FV3XRjYPL7g4iPo89lrSGYXGZ247y87m9axYqkFGYPr/D9wVghytzXernZOaFSU3+ZtW
	 F3Ab6ni16klxTYghtYEDgbAILoYlzn7zfmKoKiME+1aoe9cGFZ9p7TJ/st+8s7SdzVrUG
	 z9ydlfL/OGXr8aQ8w7peWENxDBwqVlMviM4CjvRRsIYuH3b4P1n0sl0YIOdn/SJ9UkBEq
	 2MQ8kmqSoUo2WU20+l9v2QHz1ntHFo1BFI1Cp2Xn9rOJFNOjI1I0t/fjLF6k+HtNJfTVO
	 Ne7KYLmeV+XMyfbLlVmXeuTVdyWc3CU9+aHQLqu9L9pl+2qQMzIsfqNazxL96ly2iOg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=dTXtzdZy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b="iJhP/bK7";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 795E5F805A8
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 16:55:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 795E5F805A8
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=dTXtzdZy;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=iJhP/bK7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ARForhv1703506
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fXzrguSt16b
	KvUghRoVKSh8tQxjRIl1Yar6OYCfjgcQ=; b=dTXtzdZyWeZRYd/GNpMeBB2pnuR
	TFkZsnGPJQcPVKJ+V48d6gkOl/DgxoXyhai+2o6osef6fWgTCfF7JSmroOfTwlK5
	rLEhZ2eLyme4c/htPanYEYerA5mGWrhHx1FcsjIPjK+/hygapRd9Epb1CeblhCNX
	hd5AZNCeuxX4WSdVvT2pPstTyKHfwJNaZKKVOeozSMwiCu52a1EwAZ9GaYisVF6a
	/B5nDncfze1e1uMuUxgIVAp4JE5vxqxCshTLSTIGCRaJuUNWG4UGNYHA78/RKRX+
	e5SrfxZkAEZfNfzLzP0uyjfY2VAnnBaPWnP9m4FrT9+X1HljG9pDMKvvr6g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j6pgqmp5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f5844cb60so1342858885a.0
        for <alsa-devel@alsa-project.org>;
 Fri, 27 Nov 2026 07:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795794940; x=1796399740;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXzrguSt16bKvUghRoVKSh8tQxjRIl1Yar6OYCfjgcQ=;
        b=iJhP/bK7vo1cL516ZHmx7rByE4/QygtVY8Xy8c3cZQla/ag9sy3SSDqwTcvBjtHIDS
         sl89F96UQDmhdPoq/HLHbHLCmf8MAamvxgOlmmDh+PjwHO7S/6yLSddRT2dHdRSpr2D4
         t5OrFku7+IMP4/E631Qm04/c6glverNu9zFpjFYQoJoZQjot3rmBCamMDGq98SuYLphD
         v6dNIb19klveLL5lGIWr8kI4Rrz70c8M+MWSzGs1zIQ42FpaLjeJt23YrOmY7jf4+9US
         DjlrwIFDcD5nQxbsoZZ/jcTY//54rOQN4RqluYKmIqUvwNJS3HPnAdkBguJJ9wtFPUhA
         ManQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795794940; x=1796399740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fXzrguSt16bKvUghRoVKSh8tQxjRIl1Yar6OYCfjgcQ=;
        b=bofiHCQNKo6EBFwl4Y/P7R5h95/ZxT9ctQksNaEtQJiEber+lnMRI2ajQnyUHvguml
         WD5he0rjI31jorm49MH6yDVXsgvLpOll/WNmsOP2LAuweFxvwCjtVSABTqS6MCvjlXNQ
         aAEH4y6MR94tiSXEraMA+Z+ZB6KzvVhF6wWVeoRpUhBHiFTbn+58HkO80jxQB68CzfP1
         JR+IvCkloJ2hw2rT0RqjfFLE45C4vNmoQiMyAPZ36YECtn2olhsFKVixeek2vuEvLpM+
         z9nG+Az+LiURxTvzzDJCf76Y3A13KeY6x3A1LulXZqn7rGc+bWHItzRcswNBgx14ZuyG
         OLXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFnYpXk1vnD5VGMU4My4m1aIinieOZLGLqGcnpDZ1TGsEzvTCjQHMPV0mjrSvRz4cdV5i51vKk7Zmlq@alsa-project.org
X-Gm-Message-State: APuU4Z+i3tlziRZn0bhT2+bPrzqZrNA/KX8w1LakrhhdJAdJJQJrSgKD
	j0j2Sz03OrJ2LfyjlGQDFNOqGNfeaepoe4vVF7qynhNWttlDwIxOpRH6NWFPmkn1ZRd9EiXvkFE
	eVS2Ci7Uh62fznj3Sc2T0+AmGjYe/SqCfo9NJMzq6IgOzQhzqZfaFgsBMSx57vYrKjw==
X-Gm-Gg: AZFdTZdcsZ8S2zOV/sMv5aSmUpcKPp56U4C6g0c8MSiVr0a2ob1SEXcZY/me6iSSlST
	RNrz9H7T+IiG4qRG/ITwomy7R6XLyf+1DWyLrDtti4uZABfY9ET+s3ZL3fWR44HmKLX9zFA68mR
	L9VuhSQuv+ptDGq4zwaulUz7EPwbBQKBik1hajGSMTLgDoftvvc1nFFWUUufr95ym2GyscVQ8Xh
	rsVJtC2xhKCMcKBupO8KM8kQRkHcbC8GW2E7QIlk86WPPyaf4QCn/AhOrd6ZEvWsgWnjQxXVCDt
	CWzYMvpmTAcOzs0RAUyvcJxtkekj7aeWgUAwr+kW+4da2Ote1ivBxFCrSxxxnapSz0ih8Lniobu
	EEUNxNnP+AomE+vYrnYHmrQZ6o6NkVWBqlwO5sa1EKdzZJhu+PIf5nRYjUTU74F8q
X-Received: by 2002:a05:620a:1729:b0:949:6fca:5482 with SMTP id
 af79cd13be357-949b3858dc8mr4431888985a.42.1795794939944;
        Fri, 27 Nov 2026 07:55:39 -0800 (PST)
X-Received: by 2002:a05:620a:1729:b0:949:6fca:5482 with SMTP id
 af79cd13be357-949b3858dc8mr4431883785a.42.1795794939516;
        Fri, 27 Nov 2026 07:55:39 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm47272636f8f.10.2026.11.27.07.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 27 Nov 2026 07:55:38 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 4/7] arm64: dts: qcom: glymur-crd: add DisplayPort audio
 DAI links
Date: Fri, 27 Nov 2026 15:55:17 +0000
Message-ID: <20261127155520.358909-5-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: P5o_uCP603cufXQ-YcOdJSPRSS5LNMp3
X-Proofpoint-ORIG-GUID: P5o_uCP603cufXQ-YcOdJSPRSS5LNMp3
X-Authority-Analysis: v=2.4 cv=A7H5rKWG c=1 sm=1 tr=0 ts=6b09a7fc cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=7VYxjO81rbqYX6bM38wA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfXwzLrpdoyYnL5
 Bm4whWKnrIWK00+BADEUYplL/B/XmSrDFgZZV6q6r4exrpZBwoTevDMs77JMSytZSceUWovX/0E
 K8JaPUWTwSGxQyuRs8gPI9VuRSK6i4w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfXyXFGUDERnB15
 58c99rfICrGpEhu33rOWN7DBdzkDxI2Ymb2NINs6gOHzRNZIoLrepbYZn/9PbmTa7fv5pkVx+Rz
 GelNQ5T7wFDHK2SrCi2pThJQXFpD/ryE2Z+ZRKNQ2AqPQa/314oDnuKOY42vUD+ahb2VWMyLtx8
 wQc3D0HPFL4Rdgb2ONAQdHJv6VGjhhwTRmH3WNqN+OwcbrvfSQYn2aJOC/icFuo1c0orP0BNbN5
 RuUy/0fM7EGSFplLT4fULbxvenBdHcKj9CbV6UKj46igqdQPvK2HIIKGcGxa/JgXQlnk78t56oy
 jH8MFwNaedpu9+/XaDE5US6UPJFjArkepfz0TNVxw8bWwJPDlTLf9D70wfZuxIuZpj07mS8BKqF
 CwtSKXgd3N9hm+POyGp+9Dr5igx9OB5t7ES6w0YVcTOFT7pUuPjBUBzVb79Ns4Xa2q3yeb2e3S5
 e7a6Wj8FVf8WU7j9eWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611270063
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: AXSSSOA4DPL4SUMUZQY4NWMTZQ5PEKRH
X-Message-ID-Hash: AXSSSOA4DPL4SUMUZQY4NWMTZQ5PEKRH
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:06 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/AXSSSOA4DPL4SUMUZQY4NWMTZQ5PEKRH/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Enable DisplayPort0 and DisplayPort1 playback DAIs on Glymur CRD,
matching how Mahua T14s already exposes DP audio.  DP2 is not wired
on CRD; DP3 is the eDP panel and does not carry audio.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 32 ++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 8e0dd2956882..cdc24b273877 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -298,6 +298,38 @@ platform {
 			};
 		};
 
+		displayport-0-dai-link {
+			link-name = "DisplayPort0 Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_0>;
+			};
+
+			codec {
+				sound-dai = <&mdss_dp0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		displayport-1-dai-link {
+			link-name = "DisplayPort1 Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_1>;
+			};
+
+			codec {
+				sound-dai = <&mdss_dp1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
 		va-dai-link {
 			link-name = "VA Capture";
 
-- 
2.53.0

