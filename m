Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A180F606A33F
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=C+LG/zs2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cstmriLc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q6CXDT8o
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7470C6039A;
	Wed,  2 Dec 2026 11:36:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7470C6039A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207810;
	bh=asikPa7LWy5qqejEQdPPNrT/dr2U7CiLDRTYGYxV7xs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=C+LG/zs2sdjzdX3dwg/pecJVVPGSM0ZoNjoufPcU/UXF62WcAYmk3P3OxWhhbC1DI
	 qoqmLfXRjFpHjD8bnjrBk0kfH8O2I20AjLWRO01p08cUBJX1JDhMeJRCVQrsdddDec
	 0XRPL6HzAwX1qUtCft/qzCOl8k4Zg2TjwhhPfUxs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 14750F896B4; Wed,  2 Dec 2026 11:32:38 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 07007F8961C;
	Wed,  2 Dec 2026 11:32:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2D3FAF805C3; Fri, 27 Nov 2026 16:55:47 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795794943;
	b=dtMuRh82EHFHph5ILtPTmqVwWuUjnncIyAlHKhYCb/rv8CWUJOPyU71Pb0ZoD4Y6Eqgk
	 2THvGhvR/hLbrm7qgI1KLws4NZDSO+J8IDCHtxZBmkdiGXOGx9X7RZqJT/vLpaEubL5CZ
	 TsdTL1RJblffMeVYrjEoaayQtIl/w3hWmKjsa7AZNPmf8zml0YbEzCLbB3Sk11pv0h7kt
	 Nzo9EoHgiASYbPT8OLwW7Hkt7f0kYANWKBum8wqfNddeE51pD+9iC1p0NGpsW0yu8Js2i
	 o5lTS7EX++JP6VtP/+sykXdgLU0HLx6dAj2kVv0PSBinB+QCVpcsqnbViYih9S5n8BQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795794943;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=asikPa7LWy5qqejEQdPPNrT/dr2U7CiLDRTYGYxV7xs=;
	b=PmtUdEyvKR8q5nmlX39BI7Mp6PJia2LGtmCPAvlgCHimOTJuJA5SKtCX2a11Byh3sU+F
	 hoV7g9/od50e73zLQPBHTh6JUV9pX3DkG59Lu4/D7xxX9M1xhQE9pR1gVx/x6I+Czo2TV
	 IRfNKzLYHv+VBaOBZ2ZzbgqQ7dv1APlXEMLZNkThxFmdLunWMv8sh29yBWtEvm1Pdz4sz
	 f4PNFi7w9xM3V8if2Adz90Q1CDGRhpqwS97hapO1YIujoYnYmq9/Ak41DMo7Ko2NzaTTX
	 cThXOHKWBipgtP2zVsxHrLFotXwhwtqfZJ6Yp3o22QntGr5oQr4uKA8ECV3+0mZaNpg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=cstmriLc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Q6CXDT8o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4A2C0F805B6
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 16:55:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4A2C0F805B6
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=cstmriLc;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Q6CXDT8o
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ARFp71j925496
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AlSrlFLmZff
	wL3k7gDfM1QEVNvHBDX3zqYtjiRgM0LA=; b=cstmriLc0cm87GqjflUjx8V48QG
	ZegzPBBCid+HEXcWRYX8bQGwbpws+VNQIM1udvuRI3/FR3BOSEa/0i3dSTK3bZCL
	sc40j4VEYPbJgpBTue+6iOg3YQ7eZ7KRRyhi6x4aOrtUKMzfLI8hCy31j2OtwFoS
	x4mU7gGb0gRjoW4bzb8NHbM7jR33yo/0tS+5zwcgQXwZDQ+a0G1Tn0XE4HJiQVlL
	ctUheAa39+lcmzwjI/ah0LmI/zGZSCMYD3TQPZ5q4Ct1r6B/zdd8hbhuazbrzsFZ
	pQvOk4R4kHKeM9gsaukzwWvqRuqYFgfze3cxqoQVUiBlLJbXqKT2vDSXFDQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j6u49bq04-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 15:55:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f2373e9b4so926152285a.1
        for <alsa-devel@alsa-project.org>;
 Fri, 27 Nov 2026 07:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795794939; x=1796399739;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlSrlFLmZffwL3k7gDfM1QEVNvHBDX3zqYtjiRgM0LA=;
        b=Q6CXDT8oiwrmMj1kI0AqswLi7yLp3HqwXeRyYGQpNB3ORye+4F+vnJxY1gse9u/Vo9
         0PELttJRiKnlmz8GtWA1BiMHQqw+JyYCo9sYGbLT3LvFw/f80VOX+L5vwH3Gm471Vu/u
         4ECPn4bs3wjRvZzOyjVVstPetttm5laEKePRobbFzaIZS3fSUO8qRGBDR8D87TAKm9Ax
         PDY6nZV7wIO0xel9IHG95AGeXj8ILPg5JT0ZHAufsb7pOh3ueFCC3WzheyltHYn6TyMy
         ACXXWY/1buY9q27cuVxhE5KQFpTP4k1MozFra9juO+2seY/8fv74Du6rV3hWm2LG8o4S
         y6zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795794939; x=1796399739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AlSrlFLmZffwL3k7gDfM1QEVNvHBDX3zqYtjiRgM0LA=;
        b=KSJvHeJmIT8uPc2FVtvSEnzYD0SSStdFiIECWDlQcqg52zkmog1Vx4eEfyEWpU+kNX
         KrgWW0c8Y1AUyUCScHLc6ypQQcX0GrJKK9jJKr+agmc3Wj7LQ02sxMyePSudggNknC16
         jQB+lcvS0oQhlkEBhbGIlfL5xnDJmb2/M8PRbcJvmKEI913/SgpDLfScpTRTR0MoZM+a
         nf6WeYP2xq9OcLAr79ln/DA9lbtUbIQm2Oo0m0dnrtZkUXNFumBT8Y9ThcZ8HKEdYgpS
         9Q0/TMq1AXJaJLV21xqIlIQSVYABv9s4D9rYS7wQXXjMs6b/T56KVKPLHYpS3mnBj5DQ
         GdFg==
X-Forwarded-Encrypted: i=1;
 AL+hErHoSTgbqAskEyaUtFoUKmp1voKWEiSfRl6yeHOGoIVe/eQ3Rs+iR1W8r93EVLajxSNqboXofwk4z6Gj@alsa-project.org
X-Gm-Message-State: APuU4Z9mNaAgrnva0Ax7oUFhzGuuzvjYmy+P6X6d56tPbCxIV3MEMazd
	DVfW52SFF9mxwDt5czsAoNBH4HjuvDkSqc3Ex7Juzl3oMhWNsz31z4Xmr9nuu+dZ34CO246/sR/
	ZC9oi4DLmaDs9XsNJPuuVqELo33sHhSIlNDNDXLBXF0rUm2ZMnOLJKNLf6vogDniwlQ==
X-Gm-Gg: AZFdTZeJ1aJYHExB4WFuclQap9R4Mk+wJ0NZYc5Mq1C+sLrABtFmZPihc2wqx54T+e1
	8UFuMrJwbwRfDLEzmaIyYI+YbaQlehU5UhcY5+g/I9GH37YnuQIrYyvke3Bzk5q8wIc4XfnwViC
	Ms2luYIuvDjj+KDLMgl7xsT8+xQjeBsaqhqBXPFb2n9/voe+EiZkl0evGhZi4zSUHpQEUovrOYH
	bhUsQS+jF3PIm7OfklQZErvGkPRyDkty47iGtq1BFOv+TBwd8zAHeRbTFYKG8uDpxOFQ784JrBq
	vFl0x9gk3uc9Ub+358MbeQs+tapRlp2eRcSzEa+gU4UqJXLTf3wq4Av44E/8+Y13gqQqyfqgrt5
	+Yo/pIKhRlc7bXK8BtyOnCrmdQYyuu10U/aNfMiaAgLa2Vz7wQi1g7/QEvXkJmDe5
X-Received: by 2002:a05:620a:45a3:b0:949:6e15:e1d3 with SMTP id
 af79cd13be357-949ba8246f8mr4306427685a.3.1795794938656;
        Fri, 27 Nov 2026 07:55:38 -0800 (PST)
X-Received: by 2002:a05:620a:45a3:b0:949:6e15:e1d3 with SMTP id
 af79cd13be357-949ba8246f8mr4306421085a.3.1795794938133;
        Fri, 27 Nov 2026 07:55:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm47272636f8f.10.2026.11.27.07.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 27 Nov 2026 07:55:37 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
 abel.vesa@linaro.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 3/7] arm64: dts: qcom: mahua-t14s: enable WCD9378 headset
 codec
Date: Fri, 27 Nov 2026 15:55:16 +0000
Message-ID: <20261127155520.358909-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4Bi_fWLCl8EIKsLJ9vEEjAS0jB6Gvuu9
X-Proofpoint-ORIG-GUID: 4Bi_fWLCl8EIKsLJ9vEEjAS0jB6Gvuu9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfXwkkCFfvmFf2W
 vgQqsF+bdhkjgGTluGt4OqPfw7FUlccvXaB0n5z9ZC9ecOQ12oWawiHLGT8TdpTuxdwAH8ixSHa
 P+8zUaVnMNNnKL6KECVduukx+hgXdkw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDA2MyBTYWx0ZWRfX0y7aPAEAxncO
 9Yu/7ZLi8cBOxNUVZ/h0cGEoCmdbfr347X54R8YacI7u21ftBbQQn4UXizKpXdp3XC8UAQfWlfg
 yWMVHViOhVnofrHAkbZE8IHdzMJ592s4WJMr7l3yLxJFoJCSgM9+xOFcjS3D9rT6LFnwgAY+FCF
 HeWW87e3MlcO5gkCk/iXX2N3wfHQ5jjCL+GiFGgWwuZ8D1bjcFtak7wb2/RSjjAUKip82YJGmUR
 SmEbmaOv7XcJGPi/Pkrs7maE2mNL3ZlBquRYI8jyAHdbUk60Qo4j2AmO2Mx6nHAA5wVlp9RvzcG
 7eBCxOW68iivI0LCeG+kpC311jR7KT4FfSMNklxhr8oRJ4Hi03jJMdX3uFSFvbgQ0/BLkw7kn4C
 RlUwRL8ysRc7sqtSb7doklqcKOqcGN++8pba/Txp+ebZvpqWKWhipCrtYRt5Mo1FGoVbmm37XmX
 OGU3n+IrIn6mVDA/jyg==
X-Authority-Analysis: v=2.4 cv=A875rKWG c=1 sm=1 tr=0 ts=6b09a7fb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=M8yDIIM4nUrurVDekmcA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 adultscore=0 clxscore=1015 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611270063
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: F5OLLEMKK5MH7ZE5Y44GA6UQMXRFMBHZ
X-Message-ID-Hash: F5OLLEMKK5MH7ZE5Y44GA6UQMXRFMBHZ
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:31:14 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/F5OLLEMKK5MH7ZE5Y44GA6UQMXRFMBHZ/>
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
 .../mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 84 ++++++++++++++++++-
 1 file changed, 83 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index bad49ba5443f..34ec5a52aa02 100644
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
 
@@ -760,6 +795,45 @@ right_spkr: speaker@0,1 {
 	};
 };
 
+/* WCD9378 multi-master: swr2 primary + swr1 dependent (DATA lanes 2/3). */
+&swr1 {
+	num-lanes = <2>;
+
+	qcom,multi-master-mode = "dependent";
+	qcom,multi-master-peer = <&swr2 0>;
+
+	status = "okay";
+};
+
+&swr2 {
+	num-lanes = <2>;
+
+	qcom,multi-master-mode = "primary";
+	qcom,multi-master-peer = <&swr1 5>;
+
+	status = "okay";
+
+	wcd9378c: codec@0,3 {
+		compatible = "sdw20217011000";
+		reg = <0 3>;
+
+		pinctrl-0 = <&wcd_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 191 GPIO_ACTIVE_LOW>;
+
+		vdd-buck-supply = <&vreg_l15b0>;
+		vdd-rxtx-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
+		vdd-mic-bias-supply = <&vreg_bob1_e0>;
+
+		#sound-dai-cells = <1>;
+
+		qcom,sdca-compliant;
+		qcom,port-mapping = <2 2 3 4 5 6 7 8>;
+	};
+};
+
 &tlmm {
 	gpio-reserved-ranges = <4 4>,   /* EC TZ Secure I3C */
 			       <10 2>,  /* OOB UART */
@@ -881,6 +955,14 @@ tpad_default: tpad-default-state {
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

