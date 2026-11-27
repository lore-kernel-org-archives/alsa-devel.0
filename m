Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BD4606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=HafGF7jo;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l75Q4gj3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WyoXXmZ8
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7A99460345;
	Wed,  2 Dec 2026 11:37:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7A99460345
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207886;
	bh=lBRK4r2O5KwpeAUEZlS7tYoQXgP7JweJgzDEXbP9aPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=HafGF7joK4BDXggLb/jNq/j03926+fzXVFbwgsAhsZSIsOuC5U468pwllAAAr5I+V
	 MXxMBbDKOQsZDgZ0MtmAx+YuVaMKgPwKKNAKI9F/B5k1E8rQYI8AaoP+X304+nqv6D
	 0nEh0pYgtfuwyWtTWIzg+RVZ4QCCNb0Wq6Hv/HJw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 19C1DF805FD; Wed,  2 Dec 2026 11:33:10 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7CD62F89749;
	Wed,  2 Dec 2026 11:33:10 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C124EF805EE; Fri, 27 Nov 2026 16:55:50 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795794945;
	b=oO8dsWWOU+1MqWY1E+qWh4hF5BfioKLYXC9l5WI7pz49JlaoXWzgh3GsWHorHwtBJElJ
	 vIMwV6zLSNG4RAOs4/u8GquFoV1mQ/ZOhjxG3o6AYJqHirR29xOqfFb3YGaF7/r+JmRaT
	 9KkefsFCAe4X8ll+uz/jirirfgtLD4Vr6fQPVQGE8xMumNY+b2681Jvmsvgzdwoy9iMG7
	 XZTmtDJej5rB3rdHJ1Q9Iyxjo1D5fZfe5gosFeOcsSZLmqtaCqZWKlLvUGyNx+T94ABWg
	 FU8lSHV4ZwHvDd3WKpYGodbGC/4cPzw15HEwhOnp6qh12C7ciqNhRdwsC1lEiouiHmg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795794945;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=lBRK4r2O5KwpeAUEZlS7tYoQXgP7JweJgzDEXbP9aPc=;
	b=UGh5cD7F6YHCgZkHfVBka+8tRbHQOEB0n3fyYOLh0bRNwDlXnB0/pTTwCbQJxuO7d9qT
	 ypNcWl6SmyOvYXs19XxdAGHO710NLkGvxTKAS9jODaFPjaZx6Jqqw5UrNbMgyPCe77u0L
	 KYTpJ+Vro52UlCWSO1B1V3EgZG3odXLMWRLI8wfIxA2LQQvmLmbbLK0EBoyO2AMeGfC2d
	 xqsZmy7ShLCKL4a8fhi81AZg+GRe1zELkEaAbyedoj7uAygOeVN49oALFggzh2c6+CxFO
	 wJK4FhSyUA2ySVjQmlTQ6cqFiwROZmq3GPRJLQOsTg+NKXMfz/H+tfJcHJ5j4dyDhyQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=l75Q4gj3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=WyoXXmZ8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A96E4F805BD
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 16:55:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A96E4F805BD
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=l75Q4gj3;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=WyoXXmZ8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ARFp7Sk2711969
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9nbCdb+Wkcs
	s33IJ/qGvTsnfbG3mcLCoMRGj4dJScAU=; b=l75Q4gj3xPtQT6qzP1aWYxQQZz+
	HMqeTl1UvdzXGp13Y3jS95txfQbIsskxTt46zbh+S5OP+g1MsCj+GR593ZbEhk48
	2KN5+kqpgTPelcEWdyiDcLHdw3nvOewFOpryhoGyifCbH9+t/DAwhpH8NSR/jQ7a
	uTZHwHkw/kQdLafjmjZFM9v7VXTDpBzrAjHTTiPPbde53nebF3s2RV+A6LId/EJe
	jtxbQo1KWT/NZ2my+f+JqUHSzh1e+cJlROabOFcekuS0f8G8yLUkYyOE7KPNbl/V
	bFgExzddoN8Y/7pEL/tBHjJLfbCaJog8L/KHTSTGCuRNB1TDl0zfS23Jbgg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j74gat4v2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f2005ce21so1258035385a.3
        for <alsa-devel@alsa-project.org>;
 Fri, 27 Nov 2026 07:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795794942; x=1796399742;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nbCdb+Wkcss33IJ/qGvTsnfbG3mcLCoMRGj4dJScAU=;
        b=WyoXXmZ8nlyjavYLWLjF+Ddr2EusraJTHuEODb+JzNJoRbWx9AtUA1K+2ox9NTvKbY
         TA05MQMjF2babZv89P+YdxLJXMSwrjz1Mg0JVfhtuMYdRbRrQ5L95feV7lpLwbbDhBDY
         rszbbnnZnQm53WxYqLBmNgv8/FJHG6jZbJ3zaAuCCRTYU1sOYvQnZzyfW+MIs49K0Qo/
         h346K0/T3/PTI56i65N3egA9ivQB7hpnvqUygqsjuILW6Spz0EmZvOaGgcYp9esPANdO
         r7gXgtE0hH0HPTnT4lVn0mHOSrCbiG4Xy3oAoPEO2InjjAdEILJuswSL/2sngbKuKgyA
         whHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795794942; x=1796399742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9nbCdb+Wkcss33IJ/qGvTsnfbG3mcLCoMRGj4dJScAU=;
        b=JPAO2Vj/TjC9hF5klGRv5kYhRFclnYzg0NiwbURIpFlL4xFBWVJY+1VWXUz4gpnxPD
         YI1fQUzQicX1fjea5QkQeFmkmMTvDhsiD0kwm0wbX8TCE1tZP09fFLgc6OIQRkapc387
         ZTzeZDNPf+BBQHzZGBFWlKeGldMklglr3eBPeY0KhkXymMK586eKU/wDC3cCIgpMvFeA
         sX0dmt/HFVSpavKeRGtTFTYDVpfn805Qgik+apng8XD5JmCJlR/KDxJL1OhA6axW56z4
         tYGEfelXtU9MBP+MRxsVRMnPc2jS5ZYWPyKlZXEdyo23UHAZavzQrABte1MbwTF8zead
         /cPw==
X-Forwarded-Encrypted: i=1;
 AL+hErEEJZxsNpTgVtnRaiVmix5ZDJJmPlQGJry9QDX+nqlCS69OHD6fnJbm+SQAk9rPShNlG2pf8sEqxnbu@alsa-project.org
X-Gm-Message-State: APuU4Z8o2KMLkSF97ps3Kzax9oyEkVfvPq17Re1MjIJlnLFW/aCDjQrX
	xYqw1QH2EjJ0to1Fy9bnuaxH7peC6c0uc3MdBilifrXpgLgKjmbgsAWglFKTNIpI0vjhhHYP5/B
	uxRJW9ZdWurDvjKlvW6scaXaS1/xKk5M/dYoCYxd50ExOI8HJVgVYj3i1wJx2aPJE3w==
X-Gm-Gg: AZFdTZc+XMO6aY77ZiB/yimJOvdX+mSQGdufP+ToYVjbSEclv6+7MSg/JTMROR2GNe6
	NaMr2Zejo1MOwR4jeaRg0aUhUNySiOtVF8tXJYFXcJtOf6b5Zogc8m54BSLrUYzYIsIGbbOZNWD
	Z874TXPtFNyA6wmWgIClZyrYQ91Apsu0iDOAxgc/2gam305/crFv6nMIYz+Jexsrvel89x2AASv
	mOIOIRXTEoT0Q2NNIThw5qfOPl6BYea1FoewwV6AtarGqkPsWZLG0EO3t+Lax8VzsKuiPGKaTOA
	Sc7Qfuamb2GZRr3BnvQpicSav9Cp5gviBW0khQG0d/Kg1o2Kotk+Po2x4I6xPgcdQDIKnS3Lsen
	O1bO6I1Jx1yAprP0wxUrxysXjvVffZlYYeNSwxOp/rEoaeDvGkNGDrFExmppeLTOt
X-Received: by 2002:a05:620a:6f8b:20b0:94a:1db:1639 with SMTP id
 af79cd13be357-94a01db16e6mr1440883385a.78.1795794942386;
        Fri, 27 Nov 2026 07:55:42 -0800 (PST)
X-Received: by 2002:a05:620a:6f8b:20b0:94a:1db:1639 with SMTP id
 af79cd13be357-94a01db16e6mr1440879785a.78.1795794941976;
        Fri, 27 Nov 2026 07:55:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm47272636f8f.10.2026.11.27.07.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 27 Nov 2026 07:55:41 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 6/7] arm64: dts: qcom: glymur-asus-zenbook-a16: add
 DisplayPort audio DAI links
Date: Fri, 27 Nov 2026 15:55:19 +0000
Message-ID: <20261127155520.358909-7-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: BDxaEbB1jWfiWjFxC_S-Dm63ITCoNakw
X-Proofpoint-GUID: BDxaEbB1jWfiWjFxC_S-Dm63ITCoNakw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfXxu/JvmHEb1s4
 KLIdCa3WBV99kxGQjfMPi4fnW0llawPRG1GihiKiyptqfSj+r+C9Fc7W8D4ayOn242mNlBtTm7u
 4mzD2aDGdZOfYM8BMY5AnX2HN8/8bTV0DG5kAPSwYX5ecEgyJyvMKA3DYG+hl+SRk5fzZ+Ztrbc
 zwrfbRfAGM58XUiskA+hNj0dGGQ+oX2dgDW/aET61pLA1ct3QYQmOWqdcJt8kJEjSQ8zurRUl9m
 aVL2Fzq/B5b9gnQYsBU89RPI0FeDkKtv8X/nLkp+zQuBG0gzipmk3ij9BfMu5z4uTObwQ5rY9YS
 T/DXB1ZF8n19Xc4d8dwpCyuNaZvan3iX58qsAOlY8IH+/qwsiYTEwWwWy78FOprx8vcqkzWG4pk
 O77DemjYb5LBPZ9H6S55CuybqlezgrVszUwwUs1R/i5rjodj2IQNT4Fr8BeKC8enLrAE0pNPtmW
 zCGFEHh+/qXXfzUaYxQ==
X-Authority-Analysis: v=2.4 cv=I5bw19gg c=1 sm=1 tr=0 ts=6b09a7ff cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=HyG63--OPLWJJjisoYgA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfX/PEZsJ6fTa6g
 vYgCadIi4mlxVgKqvJPSHI8iCRDMSgCArK8XKr8TjcmVOx9cYtUWwuikIg9BaeK6y01QKuzkK/3
 9zIkShPjI3JaLgubJlZb758Y071LnEw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611270063
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: VLXDIX4S7XPHXF5DCCW42H4JMDATNUTZ
X-Message-ID-Hash: VLXDIX4S7XPHXF5DCCW42H4JMDATNUTZ
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:07 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VLXDIX4S7XPHXF5DCCW42H4JMDATNUTZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Enable DisplayPort0/1/2 playback DAIs on the ASUS Zenbook A16.  All
three DP controllers are already enabled on this board.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
index 3922d3eebdf9..64740ee1e3f9 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
@@ -343,6 +343,54 @@ platform {
 				sound-dai = <&q6apm>;
 			};
 		};
+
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
+		displayport-2-dai-link {
+			link-name = "DisplayPort2 Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_2>;
+			};
+
+			codec {
+				sound-dai = <&mdss_dp2>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
 	};
 
 	wlan-connector {
-- 
2.53.0

