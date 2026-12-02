Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96068606A327
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=eKY1v6lG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hysU3b0M
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id F3B7960850;
	Wed,  2 Dec 2026 12:06:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz F3B7960850
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209571;
	bh=US+eT0LaAHOcLVGjCPIBSfcmfGtV8GNhh0noyn88IsU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=eKY1v6lGdoybAdvgf/6X0vBfbtbpOLIBik9rzDuH91f89JY/R3Tc87aFEVWDOI9F2
	 2c9ufJAs/ox3Wx8KeLg3KI7EShFSJZ22dDzPpn1bcr+3l+26K8VYkXy6sOASjzHSx1
	 5xvqK6J1/OZl8g138G1XO1rast/NVIv9AKC6Wfvg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2C195F89FFE; Wed,  2 Dec 2026 11:42:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 05836F8A003;
	Wed,  2 Dec 2026 11:42:29 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2C01DF804B4; Wed,  2 Dec 2026 10:31:13 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796203868;
	b=IuNyVw91YWccMR6apFcRfRvlvlnmnNiszt7wb3V4z7iS7kiUUMCBiDTJIsemAN8i0ZfT
	 kzjm8AwCn15Nc7+rBnWWC8kgpWFp0To94H0LT0k+02eEbz7AXjAEmQuAEDvslLb73M0z9
	 GELmZxxFhnBGp1HZECJ6TdT8vkcJZRpn5hWtMMC0sI4LRPZhksAYPbGlxY4DX7UG4y+pd
	 k9DW8lbzOiDOPrfXAcBZifSP5w59GLlNMaW9TI2ei2ijPBI2/YbP/dUXVJJDXdczlH97w
	 AYJWLQ9i2DE1RpER10FtEX/FSb/Q5gI65GeVNLewMH49Dfvn5UR6ReRPu4xzzneavtA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796203868;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=US+eT0LaAHOcLVGjCPIBSfcmfGtV8GNhh0noyn88IsU=;
	b=RpGeiiYz6mHN0OIawuOZktRIx45jRi105O405i4NQ+UFz+FMxH8CjoWmFOsDl2EMBpDx
	 iSSu8IdOElcL83V2WM7ksg6g/u5zz54xmRTw0H0n3GU4VJ3BWg8N1lvCh7ro+/L/OkDBo
	 xwoYoQV2GVCjmhHXIWHdTmmEBXR/eI3VIAaG+7WbMvwBkwPWW5ynNGaj4cLxMMXhnogrD
	 TiSmEQiwRBOdRP8YWjdzGSBkAclen4n8q8vMUfy/GRsvQ2IzXlx7hVzIElUt8SsYA8Rnk
	 BZPy43aGE/BPOWWt0pKV8YLkTp+QrM1PTokixrA74djMcVwIfXwbGxELyBkadLXviXg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hysU3b0M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A631BF8001F
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 10:31:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A631BF8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hysU3b0M
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B26pet74111531
	for <alsa-devel@alsa-project.org>; Wed, 2 Dec 2026 09:31:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=; b=K68jRlASPpMijqyJ
	rhA6RgB7UGyFCIGm15zhSaeCjnFGmLdJO3ed8phXWl7sQUuGMsXLu3T9N/xUt/SR
	5xm5bDNdiddQntOh8D0pmm07Kfd5TxeCuKksMP1oKKDtIA43KMMw9RpB66APrc/l
	77BVVo9xMQTIZou/l+mTKhx3+PEHKR8CL4Rba/bONPgjYB/Hkh4b++8UmVL7ZheI
	i7kW9rJMqBiHugyMUqo/3ouNI5kBwnFVl6yJ5M0N9dlPi8noBX2KOtOzG5+eIz4l
	0/H89hdbCdynarsOhm13nUuACGmcTKg9JUkHDrcZMn4RMUtLjcuIMXDMoPVrDb84
	LS5BPg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkjr4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 02 Dec 2026 09:30:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f1f1f2ecfso124675485a.3
        for <alsa-devel@alsa-project.org>;
 Wed, 02 Dec 2026 01:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796203859; x=1796808659;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=hysU3b0MyPohqg+v865nyGXzOslcfHa4/nX83XkblC9kAM1hQsYECpQnmt584FvcU5
         clAV1G59tWejWB/FQiq00sgXvEvI42slZHIYt7u+x/jJy/776Yn90ZzDlqkGtuNvxoSf
         e+y4oEnWT/OMtwJNeXsbFofVOamDEue/Cd7yR83Idtx69VdlWpQC7rmIlO4kzWIPnnN6
         VZxzX2gz/ooIgRoMnqmfeTd3yGSqfZ7We0HEkbGjKoHq7Z4j9cNq3AOeVlUXoD64mal9
         Sr87yKNanrUMKjNAFA68hXzAmYnvB0mIpANrEsG2bm0QnvGR1Lq7rhrxI5boNgu1226a
         dHTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203859; x=1796808659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=GHesSNwX+/4qebkcGLoFkLpqU1H3d43LlzNPYTLHVWTGnP/dsaXA+BRL+/Vfyy3I7k
         7ythGUOSQpG4j6+BgAOtwlTODHqFY5dYvfi/WCnJf8wENBbPaCUYCcIkgZtdFvF6kMhc
         3KkOiaduWSkrbGgGe9TMqwvAVoCgIa6hvO6pSMaDaI3s6aXuou6xk/fRg3KzZYuVFC3f
         Zc924wo41P5fs0Yq3btrO8FkkLrzJwS99KnVXF3nfgXZbWmyJ939WFPG+HjsQEBhZaSz
         LI2NWxVxY68BMVuTKgfjsMJpN+LdrF3V6QdScB6SVCNl6h004PtPXh9REroZzAgEbL4S
         u8KA==
X-Forwarded-Encrypted: i=1;
 AL+hErG3XJxdGtwcEhnSLAseRNsRzB+AQP2PfmRS/SWU2+q8bky/6KchgPIyY2AtyktzIo4oR+iqcCM6PKXM@alsa-project.org
X-Gm-Message-State: APuU4Z8nDxnSHKi3VqW3e//MOm+dVkskosSNMzQSLUTlh7hVD8w6B860
	gkS7GGO2fFK8+SiSzHwnfGmY2X75MKbQrBQWT0PNLA3F/yfSJMbqeV6A5rTDJLMPQD9JCmrWid/
	FkYSmnOSCc2TVFkVhAC6+UJ9Hpi/fHkQJgORI7QFiW77rzgIR0B9K0mjQNHuD/l788Q==
X-Gm-Gg: AZFdTZdm0J7x1Qrx+O5uAUI8Ct24Yu/bBPCGPcAHpnBQp0f9+ytz9XCUl1bAAoIM3ev
	A5gT57xx/vhRzjqKzHyRCzrfeVZUGQVy4jFsHQR0Y4b7z6kP6YuOLvoyAhZVGU68UwHmpdJoLLT
	1lqYRaMbGcZ8441vyNfrQyovnnhSjdqSWlOsoQGLfMovbDMfZYsuqraTlMRWZF3U3A+zNamj4xm
	RTIJwad17jY4cFhvBknoDzfyILC3PoUDQ6DRrCd/JL8ReqSsfLda7mOgZW25iQaYjNu0TKqoJzP
	GzWKjCqX5xwPZgkOJWH7YlwBel3lK0MrNxXgGfHLxm68pQiygmLQbGQ8dqDSlJfajp67788Nm6n
	2AFQ8vReHa7w7/cmDrjQx3OZfbhlU2+WXLlNjRAogWMtAEQ20tChjfNyLSJd7JkeZAXp46Q==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id
 af79cd13be357-949ba997457mr7485695985a.4.1796203858680;
        Wed, 02 Dec 2026 01:30:58 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id
 af79cd13be357-949ba997457mr7485689585a.4.1796203857985;
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae8d0dbsm1336742566b.31.2026.12.02.01.30.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Message-ID: <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:30:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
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
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXxXbjeO0VrcCd
 rTaLtl6AVfXhvdwzQ3PHiqk1cT1lU2nu29fMDjnYBynYiJb++2Yu3PDYtiSEynbieVqzZWZgxKa
 +ynYaIrYni5+wvidzCUpcXCHMuWeGEcHfhE0zxGTR8gV6UAw3YqVG9pt5gWtS6mcVKUVOO4JVeh
 slcHmrxxS56bPHqBZXZMWimYi1sdxys30VH5j3KtwEOyHV//p8E5HaixiSSA+rn7/XXV3+HIPqC
 zu7UNfHZqg8eDKgpHGSCXy8d8aSStzOQ08UbUARx1EYYb3BPk55G9PNG+7v2LvZ6X4UdXOWoRHK
 hUWyM+9vTw27shTwM9RzoPhiryLYes3q7OaW5mfJMWHp9OHKjYpzor0j5XoCP6qG8ktOA8xk5ll
 LWzJE0xGGCHoy1L11CoAau8kdKPjHfuFnrgrUoes/qxiTY5hiVMAaakJqMMeNvqkHRGVohTTCYY
 iuHA/IfejvDOwoQKcsA==
X-Proofpoint-ORIG-GUID: IwSUsXogJWQoLfJlA8WVZR8f9llY0mVW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX7U1SmGqHMuHB
 IhsuCs3/oqB6o7r9TzWZkiiX0hRu2p7lElRzhF+Zf6E7NaT7MWhmjIgKEJDZBIjn8GXoeEC+uZY
 DwEzCVTLGvoI+q4uv88AhcaJnsDDiRA=
X-Proofpoint-GUID: IwSUsXogJWQoLfJlA8WVZR8f9llY0mVW
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fe553 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037
X-MailFrom: konrad.dybcio@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: MHIEI5FKNCJTIQRUD4WYYU52KJNJ6IEM
X-Message-ID-Hash: MHIEI5FKNCJTIQRUD4WYYU52KJNJ6IEM
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:31 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/MHIEI5FKNCJTIQRUD4WYYU52KJNJ6IEM/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The playback-side WSA SPKR codec DAIs sit next to the speaker-
> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
> buses on the same WSA Playback link. One MM1 playback open brings up
> both chains via the machine driver's multi_direction_codecs flag; the
> SP<->SP_VI control link in the topology handles the DSP-side pairing.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 58158b51fe29..93bee2a97e54 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -257,10 +257,16 @@ cpu {
>  			};
>  
>  			codec {
> -				sound-dai = <&left_woofer>, <&left_tweeter>,
> +				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,

I think we could use some bindings for this, perhaps 0=AUDIO_DATA
and 1=VI_FEEDBACK? (the names are very tentative)

Konrad
