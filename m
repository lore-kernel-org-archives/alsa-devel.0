Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601AD606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=nRqlkQP3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZ1/pRQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eo1ahZka
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 80E1860621;
	Wed,  2 Dec 2026 11:56:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 80E1860621
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209023;
	bh=L7Ouef7CQ+7siwjtJGzR0a/xRdTeTLQmGw4bBk5lAds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=nRqlkQP3+W1ru258qebg7ouessB9U9UH4miVJqKPP8xLHwxyIx9HwaeBa63K2+YaN
	 YGBFwGyWOHasO+2te6D0MjP/O9JdAcB7V2+71zNEPZlmtpQQGdL9J34pDR0HNEH/uo
	 NmP+X4dRJ8bIDW8W2rBeHa6VR6zmtt2xDRuF8cwc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7D104F89CF3; Wed,  2 Dec 2026 11:39:49 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4BD41F80618;
	Wed,  2 Dec 2026 11:39:49 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 706C9F805F0; Tue,  1 Dec 2026 13:48:21 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129295;
	b=PbTrISELW6PVz4BeYLhKvbmEnWgnRCWQP+6QfPte2Vq4XCZCGNzvQET69Zc6OAdkYFAx
	 2ziC2jQluXslpvWfrxQYxA5hku+7iv7OQfjdUeJI3wH4wSa9JmWD/NiXqZL545K9zZqga
	 EXYEDYkkzHhYQw4JFeRQqqWH9HyrueeMlq5xMcvV89Yrc2egcVMCXV09GmDUoOnnUSBFW
	 AV7lSDnRRk+J9Dk+p991bC4sUFyZG7tJw9lN1hX6mzhgH/3zZt5T6Z8wtuRhgkNxZzHSV
	 A8oP2SC4P2LZribIOK7570E+J0pOQ3YrTzI8wRX8BfWKaSOYJSspyKVxURlKnRnL+dg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129295;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=L7Ouef7CQ+7siwjtJGzR0a/xRdTeTLQmGw4bBk5lAds=;
	b=i3dYIe816zKfuTb8pOIY9yXUw+JZLPkb/Hee3eGRkiguIx621ePQ5oe/t4bBhaWt4RG1
	 OnfiQb2SUHcn4IWKDgkHXR442rog8MGLymBn+7J+9k8hVZzUoMiaubdaWOOaFQmGp4MtB
	 ag3Bx4e++GdoCKuDnABXAcAG6pJ8gVUHI3QNcIWX7Dl+vYQQiLUPmD4n9UzI1VESlD7ND
	 zGaWK/bRHEdCSxtohokkTNAuvEUxjwIcN/iRNEI/uF/CLtTv1Bcm2e/lX7mS3MHdWgUFD
	 IAbWy8uKYBkUXNoKPUN2TFxKHEF/T/VWFnFxbKzo+IKPCD/Kv4gs8HRDKTw7IgEYCoQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="VZ1/pRQJ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Eo1ahZka;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 32674F8049C
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 32674F8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=VZ1/pRQJ;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Eo1ahZka
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQPFI2313384
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=VZ1/pRQJjyApxuir+vzsaAoVRBh
	dTqgUDEL855WeWwUjkT1UjP5ANWFOO0odHD+wE+u7rCJiqKBqgUBLa/Lwima7Itr
	JYryY/LSDdTh6PWF14uyTywOg/IL6doJRqE1zyGIVX53LdKEsRxpKA6wtFKxt+5i
	nzuXl/FN3+gx2hTcn3OnvudL2Ry23/M+ixC1sO6fr9ShSWTfeM380l0MTfQE3XK+
	2cqUPNdRppRy6sVzSItxoNSZbMbT9Ay8F3CqA0gsUdMzW88t5GHMADKtcbpKrC9D
	VHqVJbleSOHWMqTIaOFeoXhJbj53845jBBeGSOoFBzLOEkKHiS/q9Zm2ASw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c3t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f3969a2a7so1602804285a.2
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129291; x=1796734091;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=Eo1ahZkaqf8Il8+aiJ40x4o5/C/biIvrWvfGFuJ3m/u6+Zd3iBFGUkiP0pbSFzI+Rs
         FL0HVQayv6co4U+5D+0CydacuwXef/brOoNGJl8OKWAfjc4EF9WOaSMwaczXGn1FE3E3
         kTnFy5Ii6Pb5v8EQfB2VYnLG66l9xl1KNqU2pjlzaqfBb3KfWNc4tf06KAAwt7D4x6kI
         ZItCfmuZCB50gm5HzuBqyO6NFiK5QUoCuASaZT1CYWB0/92srmuy2D4Fx6w7355Fll+y
         +zpO1F+c9vm67wbDPFqhg7QZQGGwzX+j+w/7pdZf7BrDvwQ2tya2zS9hUt5i13Stq493
         hTMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129291; x=1796734091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=CkP23B0DSqqOtI+jRE1Ibi65HPQcA9WOat4JMfZ4u33dXSt0JH1ozYAxcClRPI5Yid
         W+zcqEXYJw9Um8b09t7q6qmjUffmEI74fBWCvH3hJ2JbBRwEMHvl0w5vGxc6tdomkTVg
         JYNkHCitBHUDCTDktlnIXCv/7bpTrZDeeaYNpoM8Rxmk04Zq5WWXxEYYZxlocTyki+oT
         8KX/ETK+5KRGLm8JVZJ/XUhrMRF44iCmle8jTxyrCnKt6wHUyrjG2LUrLyMCjYa59E8z
         /HjlKQJsgt+66gSl5HoFKsCFfqk1XFT+n/4u7efQOPzEM2+CGkVCVvL2rGqVuQ+hH66W
         otfg==
X-Forwarded-Encrypted: i=1;
 AL+hErGcpz7PRECq4VbWYeIuVxCUqTH7Y6nREP9+Q6/uRBS4EachHHcUDWANAUBkENcS53gQ24rSU8acrlNW@alsa-project.org
X-Gm-Message-State: APuU4Z+eCL8R/wD4YlaIbFUEG2n3XBwu4o2eZO+gQ1MWNd5i4jHdLpuK
	8XMG1ZHPTQ+np+a4e7/9HmlIvaIPxeJJ9W854u6D/WMx6ua4DTAkf4yUGy9/AK/BmlVd9hBNQmy
	sqoZju1REZgMhD0PFRJHIJOuzG5aPeJ3eim9191cbOR2nAYI9jJagNJ2F6/CANUSMjQ==
X-Gm-Gg: AZFdTZfZ+MuehNz3GhdluzDwkMbGkX56iOnnKZRn0BoErilRs8EMaRAN/JjRLn4PdWn
	aaaPjCyqlHqmfiALJW6YsBkgOhl/WnJC4n4nQyTKJg2P8+3VjKrQOh1avgFv+AJfw6+GPcFhrBl
	CUdAwhQBHA9t2ZEbCt1MQr83Veyprq6hgBhpORZOmcKPz1neWj3uMv+2ch4EO295f9o2WwG/UYU
	bWjxtdE+D2x2Cszdw1MEHDXL9RKJX5NqL+be71FvVn4fqpIFH6sPm6E+ehth/eCPpMgCvfgMAD3
	JPXTnyfp8uBZjPd3slum8aK8BJdK7UIQkgKms7pkx8nMYbnYg6NyDohnuhhLGf/VGY4pEWsBerP
	3NNzOCas3w2G+qmyZTHdtIKl4s2sDr9FjnMwTkQLiqaFuuhjhqAY/lI4sbm3MFH/n
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id
 af79cd13be357-949bac8120fmr6578146585a.76.1796129290630;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id
 af79cd13be357-949bac8120fmr6578141385a.76.1796129290153;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:09 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Tue,  1 Dec 2026 12:47:32 +0000
Message-ID: <20261201124753.196748-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7n+zDVPvYI+m
 L/9omOauP2dmlFHp41tyjT2LmfVbLQfO2a0kGrBFO4M35xwNR911VrxW1/bcQm1JH40Xj+0sz/I
 K8BGRJUQXMqQcCW26l932TORtqK0XVw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXxReBNLE0sXtB
 D1F78LuEvbDIF8sgFDPPNnxWESe6dxZKyuFPtiAki9S/VSGrS2jOwWvQ3dIJnbBwEVuARkFNafg
 OtxN/eZufE1/foXYp5Gboky5uQ/byHHmC13uzXpvssFlKYu13QWDIFZSYYlqmZrVFdZY8JZ8dfX
 epNz58ed0TmxTIQiOrWNhgzK9Rb4lFwufAQ5o0lpGj9QMRMkbkrBAc3zZVrxhFw03APu1ii5Jt3
 TYJkbg6ZPs+chKU9fFYmIqWtocno/omycg9PDoyYtFf30ikEI4AH732QChBCxKSRcH7kGbyPNEV
 tPaywu99Fpz/443ozISv3qmLcTcJ/EMrhQ5yKEI8iRK/KyB+d83R8A+lMIu45uls9WAzSiwhNgV
 GlqDL+tBw8P0+UtO0ff8QHOomujCisRj1iNZFNiK8eqbNJAVbAH6PDGpE05xu5QdrwbFQhudhh8
 vCkNRn2nioLyIZDIvxg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec20b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: uEoYV9WnDTAkfAquTS0YLUeALYZdJsGI
X-Proofpoint-GUID: uEoYV9WnDTAkfAquTS0YLUeALYZdJsGI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: SJZLGULL7KDNPQMQJCY6O6NQZUWTGG55
X-Message-ID-Hash: SJZLGULL7KDNPQMQJCY6O6NQZUWTGG55
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:10 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SJZLGULL7KDNPQMQJCY6O6NQZUWTGG55/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

