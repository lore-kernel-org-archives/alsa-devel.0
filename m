Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FFC606A335
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=B1sl7XqH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+mkt44w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vtv6niTO
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 754E160382;
	Wed,  2 Dec 2026 11:36:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 754E160382
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207777;
	bh=vzVbqTwckelFM+JfFkEFT7ocpGQD9Er5Tekx2FcRpl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=B1sl7XqHJs+eWd6cme7zRDmihjqTzm2H0nh1O5DWKOZEA7kvveM/0aJgkEUj7YW4I
	 EIjOp/MtSiDsdqBAXTzTTjUzBjPH2ersl1sANwfeURl+9WtWdqa1Hum/zOdoE0sfZi
	 r/owC5/J5bkAZXLkmk8CaVS7ZrgX196RhM9SA1Cc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BBCFCF80699; Wed,  2 Dec 2026 11:32:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 923ABF80CB6;
	Wed,  2 Dec 2026 11:32:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 725FEF805C3; Fri, 27 Nov 2026 16:55:43 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795794940;
	b=j1+KeE0e42GqwfOOjb45X9lwv2ZWL3woXRzEBPPIEgfxJzoXTU/oxtjGWaC7j9cLflbe
	 l8fQIox4mFuZKFWnrI5j5qoGIi1dDBMWpokOTYhwAsShq3I7U6sPiFhuTnvJZqcMnjU0L
	 jHf2aucZzRezW4rI8qbgE33Pf69ROvdWeKUvInvQY6RJ5SbAksbScPzn5aZ+4JDEVyt/X
	 lVF9y8JX8bXyqOnKoJ6drNESTe0I4QPEgLug1VyqH2Xcd9wd9ScUAhmDdtyv4e7+A1mWq
	 6NlVBqnnvOvEv8lUB+yM4wbRVGajps3fKNMpJqXZkI3rw1YnjzPbhdirZYcrnob5aBQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795794940;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=vzVbqTwckelFM+JfFkEFT7ocpGQD9Er5Tekx2FcRpl4=;
	b=bxDC8fAPXYWMsj6L7h4giz9UCMTb/7uPR99IkUySGnvCXCRIDzMkhmscCpCQ8jztOrbc
	 J/KLSEYsD8DYwu8Uof9jbkCY17XS5fcihG9HGAxU4czAdzgB26aCV/SvQUZ1eZ4xS6J82
	 RQD9ak3hYIPkAJzjw6byfp2COlvq0HHN0QtGyKE/sJ80waAVnoxtpoT7gQDh6OKwlbFJC
	 NIQKT0vZFGhchnWsSuQFWfi3FQ4JZgIA37V2EIxTHaJXeEUMsZt8gxTH+4qPe7ASWnn3E
	 cHJAi8VxF26SVUx3QojEij70ohxyWrMHkgyA9XrTiMjULOjVlkFUWuw5bh/cT1M52Ew==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=D+mkt44w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Vtv6niTO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D62F4F80095
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 16:55:38 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D62F4F80095
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=D+mkt44w;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Vtv6niTO
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ARFpYJt2211621
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ik5GCeWTPIz
	UVRrf+QprTbnVoLBztsQDcLvWZygkBIM=; b=D+mkt44wAtnZSgv1DpLQL1Igjz9
	Hfm9TnW2W7Nf4hW+plbI7E31rGweVGPfqhQm+CkJAYruFr26+znDPcM+o15+mNrp
	eg3UFfs80Xy9OS/f7JnfPp0F2cK6/wHAlHivODG5G2VvRjLW5kGOssJcQwB7v2EW
	u6Oazn4olHK0bJPAk1Kf4sm5BHGbtvqvlWMugPhAmZPjMbTJi2b5niyI6O60BiAq
	tyr6pY3SJbDOKBUIegfqcmT3OC2Fl2YfihO6uMmOPqp9WWqZoNzNFGeVB8FlpaD0
	+WmgEpjgj0HcSRwkf9KhXZzZYxbsdserOr4fDoSIzBs+UdUbbJPCWL57p5A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j6u55up34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:36 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f26dd2165so1963740785a.3
        for <alsa-devel@alsa-project.org>;
 Fri, 27 Nov 2026 07:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795794936; x=1796399736;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ik5GCeWTPIzUVRrf+QprTbnVoLBztsQDcLvWZygkBIM=;
        b=Vtv6niTO4xb0vDi6HPgY/uLbQQCPJY7cUItraNJepzVB1ksrfbcfysr4fNmXRZjSsQ
         fVT2nseYIQ7E6oA4GWyOw7cCeXZN54q8C9ETq3Ui1j2MH4+SvPYVr0IGXtkEYsuRJPE1
         9oNVnWpwBBsUlf8RR22SqqLJhhomUrbEcCR0q5JcFoNeRozA3nScig3VYRGHoIdOrYuJ
         H+aeaTPna8CmZCDGELVkW8zFr2Uk60TjTA9jTR0dJ94cYLbBhbAZjqYvKu+Ovl3MDxjw
         3OnGdxqQ/bxm4YLWhj8ugqOMGlb8bS5nEmmwa1Hv+YpnDyARjCiYxK41q4k1sIQL+o9D
         /+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795794936; x=1796399736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ik5GCeWTPIzUVRrf+QprTbnVoLBztsQDcLvWZygkBIM=;
        b=rzhIt06WPlfl5W4RpI8Tt9qUuA5DcwYwQ2ju7l2LUnN1lHqevstDf/Hls2Asr/habQ
         8bYQv1XmzfNPsnO0TQIFhRCquBzqPn0luc9EfMJk8p6u0iJTikm8rhukzxu5tZvOY7/2
         /yPWtveD6u9oT9BfTRmO4OGsmsHEFjb85xJj0O29CqLBkU9hDeL8NMeP5CfMku5kyUMf
         08uJHbVkOZI+XSv+wxy2MOyb3LDkrKKqdPUHkiYUVM+FvsBHBAiRLSaVFs44/wVnpPjV
         r6wG3Q5zicbOaJ4r3HxeozDNprGb62ZZmlX1rgUQeEnJIJKHi7RzLP0OwNgKvH9jS/7l
         3RVg==
X-Forwarded-Encrypted: i=1;
 AL+hErF42jFBUjWHVExqXigthzSBXc/K2Th5XQApuxctm0PxOM/S3G6N8MYKpW7IeHMxOnCChMTaAaHI3z+5@alsa-project.org
X-Gm-Message-State: APuU4Z8RxaL8lcyrNrXTbEV5K6vwodz1mmJ/3EIzs6dm5h/n0yOP+kE5
	WBFBzxHU0Z/nao3dAQSVQbAue+RRATIBGnH7HbKbK3d0hrNnb/UIDShJJniTOsFWPmf65FoNz9N
	C0WOpKlEBS1l1gmU5tH6jo186mY653UDHoWD7J8tnpEZxcwh/VESqXUJYDRpfFMOVSg==
X-Gm-Gg: AZFdTZes66uodiDKQ7Zfud033nNwbeIfWHuZ60fVd/T2Xf6iY9olZZMjUf9v0WdqTlw
	m6QCwmeQGoU8TOtCcEPFzQFS18xehGYihDBt1rNaxgrdc63G5qnHzodILq1ex+URya9QbaqIIQL
	xFkCPUOt3ok7D6iSbkxAaltkvJntH/2xUaoaDM/Pfwnb5r0FF3hECJNpOI/VLW0ZR6mcaSX16N1
	3vkjIEfuchVNxZwpQO5NIdRp1E/OVTMJj4LtaEM9wOy7YTpJImITyeGwld51KvyImCyHv976Ln9
	0LpaWqHGV0DXp3eyqB3vuw8p9dpQSKE5bUplIgt+scA0xfjn2lpR7XvLU35Yj+gcqu+N9MKuRQE
	ri/YS6BDaEPkWm+dkray/IvvWHhTsRyATkf17IpLtGocpd4JKNDHm5A5OY9zVt8NQ
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id
 af79cd13be357-949bab4d986mr4472258585a.73.1795794935673;
        Fri, 27 Nov 2026 07:55:35 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id
 af79cd13be357-949bab4d986mr4472253385a.73.1795794935156;
        Fri, 27 Nov 2026 07:55:35 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm47272636f8f.10.2026.11.27.07.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 27 Nov 2026 07:55:34 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 1/7] arm64: dts: qcom: glymur: add LPASS macros and RX/TX
 SoundWire
Date: Fri, 27 Nov 2026 15:55:14 +0000
Message-ID: <20261127155520.358909-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfXzO8hEXr6CWNs
 Ei8zoH3bVIOyPICeY1ZfLlj7W2ulR1spYjVwxIP+U8uW2s5wCsaUIemsL9N2s5oAMBne4Fgvu0E
 MhPle4ACfogxZ+OKFkVDJC4HVGAaRmg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfX5jdLPuOzrtwR
 9XOmvDsZUpVKTnSrN8qhSCC+mKjRvG1oo+CkZ01FcJ1Up4WI05YrTWiozY0E5GCKVKzYbdJGjfd
 tQx03hOTYDnsE7jIMOHC1Lc4Xu3QPRaGdS+XLntaUrm4AQg8nFvBbXOgtvYAJOxsSlggxjhU+ZR
 uvoU4L/kXecBvvb3eeNzUgvDTaC0NN8A21/btyeEffDJSZOzKXNrh3zkwFzS4b8IRNnd/zRk5vW
 to+oARrgUarRyBoneCHIXmyV7q1nFq4Hd53WHO8EtHcIYTBTMfTygceEwZSijyzWNuH0bQ7wCl5
 Q724e2mkx0vGde6aYVf7Pfb4/NgG1ky6oK+zXvY1ZZzISk2RaOIaw8aqObLgwWMD6Fdai6e8lSr
 k9ecZwmiFRf2sgGMsllQTsUqoYYT4TrAwx8yERhV8f5qTyKfnAefuTZNexzarSNjoqczRxE7Kzg
 FZDQtCfpvnGAjSGGLUA==
X-Proofpoint-ORIG-GUID: k-5AKoD-Rg2UptzNsr9g_9tBLVkSa6r_
X-Authority-Analysis: v=2.4 cv=Z795j3RA c=1 sm=1 tr=0 ts=6b09a7f8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=Nhn4Pfy1faAZ1d8doxAA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: k-5AKoD-Rg2UptzNsr9g_9tBLVkSa6r_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 adultscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611270063
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: UBZ4FHXFF5WTI7ZJMJI4A2UTJUYRTNGH
X-Message-ID-Hash: UBZ4FHXFF5WTI7ZJMJI4A2UTJUYRTNGH
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:31:07 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UBZ4FHXFF5WTI7ZJMJI4A2UTJUYRTNGH/>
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
 arch/arm64/boot/dts/qcom/glymur.dtsi | 98 ++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 165dfa11f17f..9cb7506656fb 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -4669,6 +4669,66 @@ q6prmcc: clock-controller {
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
+			resets = <&lpass_audiocc 0>;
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
 		swr0: soundwire@6c80000 {
 			compatible = "qcom,soundwire-v3.1.0";
 			reg = <0x0 0x06c80000 0x0 0x10000>;
@@ -4772,6 +4832,37 @@ lpass_lpicx_noc: interconnect@7420000 {
 			#interconnect-cells = <2>;
 		};
 
+		swr2: soundwire@7630000 {
+			compatible = "qcom,soundwire-v3.1.0";
+			reg = <0 0x07630000 0 0x10000>;
+			interrupts = <GIC_SPI 761 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&lpass_txmacro>;
+			clock-names = "iface";
+			label = "TX";
+
+			resets = <&lpasscc 0>;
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
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
 		lpass_vamacro: codec@7660000 {
 			compatible = "qcom,glymur-lpass-va-macro", "qcom,sm8550-lpass-va-macro";
 			reg = <0x0 0x07660000 0x0 0x2000>;
@@ -4787,6 +4878,13 @@ lpass_vamacro: codec@7660000 {
 			#sound-dai-cells = <1>;
 		};
 
+		lpasscc: clock-controller@7680000 {
+			compatible = "qcom,glymur-lpasscc";
+			reg = <0 0x07680000 0 0x10000>;
+			#clock-cells = <1>;
+			#reset-cells = <1>;
+		};
+
 		lpass_tlmm: pinctrl@7760000 {
 			compatible = "qcom,glymur-lpass-lpi-pinctrl", "qcom,sm8650-lpass-lpi-pinctrl";
 			reg = <0x0 0x07760000 0x0 0x20000>;
-- 
2.53.0

