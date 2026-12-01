Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AD9606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=qm+VWzJ0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNXcrMfR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id ED34E60729;
	Wed,  2 Dec 2026 12:03:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz ED34E60729
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209418;
	bh=KwdjPGF6JK0bIn0kjR9YJ5Bz1LXgWGScrH6i/eFzs8o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=qm+VWzJ04eoXNZYvJ69pTKZlRjn4JNPTovvCdZ7ZzgUUndLiiokHw9ujHLUL9Y5rw
	 9w87bhUEQBwInsquPyF79ldVk6Muav8Xn1FOzajCWlaFJwZULpSTrOndV+NHg09Y1C
	 p8OFppLwzTTmkiZV5ExggMoUj6TM0fCUFHNo284A=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7271BF89F28; Wed,  2 Dec 2026 11:41:43 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id F1EA9F89F15;
	Wed,  2 Dec 2026 11:41:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4B925F80537; Tue,  1 Dec 2026 14:03:23 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796130201;
	b=FW0OY7b2tLcevnKQdJmLB160VkfY2RD1/0vgF/tGItyrnBG6q6uiZAMzkcN9fbx1Npu7
	 J881SI1rHn6hrVqGakEU9+PyYbAAqW0vexeIcwaTqkYMZ9wvMERvuxQENeqUukqzyT3On
	 U6Wv/k6YZKbDy+YCrrl776VD+gnJSRmj9eOoI69bcoOnu0nP4lTEknxCVTG98+BF6gv02
	 vsODye7sM80ni7fYoc56oGK97zSYFyQ+QesNBs/VlMSbbrSVylGcYFx1h19aXBYjemfsP
	 dvaKfNhyISeB4mb6E9TGN98OY4Sg27Rdtld5FhxdxcVGVhbA04aTKtkJnEao/DmLtGw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796130201;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=KwdjPGF6JK0bIn0kjR9YJ5Bz1LXgWGScrH6i/eFzs8o=;
	b=MKi+48VdVbdsPTWjlfmj8e258Auzr/bSqbvmrDPkvYquCKvXLzmCWfohcm2/if0NiaZW
	 yBa22NUoDEyQpLwIZaiUkt2H0XkWGsonMxRN9SEoZfKWz3zDM31/oALr0cWHwxrchhGLo
	 kEpsyMHZDILk3PQIMm2Dz0JE8RA4uuTCMZcHPh56cgxI/ubJhlQ8Lg++MEbmFXM5BOOw3
	 bJg78UyOofhLi+ZPZz5bAtdzFjMayK8jYKa9hcGG3M968hrX0hYuvftbuxqdjIOsvRXss
	 vQ6UAGJkghNpaylr6qA4nt/3Y+CrJhV1BYASGHv6PnByFpPqSBejsaSJUOVSgTPZDNQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=BNXcrMfR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D8B49F8049C
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 14:03:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D8B49F8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=BNXcrMfR
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1D1eY2007069
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 13:03:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=; b=eOcBs8jAGw4M2pzb
	TOm9LxjUqzlHfohDztxvPnYYTRrEIVgjeTA1xFdLrF+P/CiQXIig89+UqCysS+Yb
	ZUWJ05iS8g5CQGldj9Q87o+2I3JEUDKOsc7LaMBVB55B5Xe7ml9d8+ILxgf9Wfc9
	E0pbMwoyQerHHhNgLkAkjnkYM++P7B++LNgobJhNrgG3p1+WBNv9M13zAb78MZvx
	23fjSjmQSOwjhBFx1aMDX+z0hPLwNJJE3SugTcD37qgtPeS7MOB02Tcu1VethZsq
	D/ghTUIc23oZcFwiOq6n4GKIxY3pVBevXmRwi8i8uPdmEmpmWxDiU+YTdrXWNvLz
	drbVbA==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng16kb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 13:03:14 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-71ad802f058so322650eaf.1
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 05:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796130194; x=1796734994;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
        b=BNXcrMfRQZJd6HM31cllFTUzEJEVquroCifnimdhEY7+QSjs/hiPkRFqDSRWNPsPY7
         D9tGSVTR0+DztCoYgLHPxjJtt4LfrYPTWwqWZL3nq2RHka6RQNF9WuURinAnG7teMgKb
         98NpwsDKoVEAEAbGod2CuiomxOO3fCd/VGC6G006PhpfUoDku4p5v9JCsUIkVmfxqBD/
         20H8wKs5lrbjk6au/08CplHsVnG09Niq8ung8P69pqbPCTbpvqYC76RChWE3bdaFPeNp
         3GR9+JKlq3NvndU4KTjEUHbj35JP8fZ0VNEBm1UL0OdHMqu3cdjfnZdEKVi4h+EDe7ih
         bxDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130194; x=1796734994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
        b=ecj4wHKVDSp90a3XZlU3cEVKL/5Ei0Q9VZS4F8u6bQiG4tT0ARW2X5zDLwaHsXIJon
         KeVnjj1MjjjH+L4rf4PD+JqB/ZZZMhpYf54Pb0QYsIZjsJSEk/IigbesovJsI71OnVRZ
         jXPHElYVUB8B0hfMj2SnP0JiJWHH+k19F0mLOs8nMYSHmDJ+9qTVHUfb38x1N60rtgvv
         xTSSj/2tGxNu0kv2LbFweCKbjlJve25KcR4IvT4lhvjGuosrfAT0cnq1vrAAVjOcrm/O
         oWKjdFsNF70a5W0tnhV1qO7tf6Dk3RcI7PWPUAJy+yzoCFjcEbfz4SJqjiABrj/sUoJI
         +Ydw==
X-Forwarded-Encrypted: i=1;
 AL+hErHLIsUUkwDEQ7f6BJNZ1WjHBq51yxHiobCzNXpqEeMJvaYu9i9V1r/54zQ7RGE+i4xjvR5rzw0tCbTx@alsa-project.org
X-Gm-Message-State: APuU4Z+JIHL/Eq4cohZrbfnlyxf2Msf6lOPMw2LnMR7YzPAA4lqPU7c8
	nfi0pt0ggbiAcd79j/liq3Bd3uKVPU2ndXA7m/15+d/bthErjeORjOH6Y5njQt6G3gZD4JM1MDS
	pxGaltPt9RLVqeTliziKdeszTODej52Om6+Mz2xJ2y95O4MnJtxV5nnQyrDZgZEKL5A==
X-Gm-Gg: AZFdTZfhSBHwrRPGY00FCF8FWQSO4s4Q9dfO/ODssPqas5I/LENH8PdvVA/cjUeIvl+
	2SxCoQkJFGWPBnKDXQpUDF3ZtfymHLpULcL5wRfwBO9iGHa5riFn31UV0mMFjJTPttBIJm7qCyw
	Smpy3XVJB8hj1T3aD1SogLru79rypLcNzTEpurRtK8L1nH4Gux6uyLO6infHkkSjqnlKbh4yymr
	izeyixX1k+lMaQ2S2BB/ECJ8M9vEVm2lOWHef8wJm4MhHlWzmDFeImGZTwt2ului6ACFsonkv2g
	kK7hQsTO3cqmxeVAsxGO/GJW6F5vI4b1JMD7MYOmQUCkq7aXSC5OIlQzVTyGropPbqSCqpxgLF2
	VknP+cx+gdaS3+4m2M97pcttCicAqHGyZpomy3LPXSn6Sdp71YvC5QjuK0zPN88eo1KE/Rw==
X-Received: by 2002:a05:6820:3404:10b0:71a:c9f5:2e01 with SMTP id
 006d021491bc7-71b39379408mr36809225eaf.2.1796130193420;
        Tue, 01 Dec 2026 05:03:13 -0800 (PST)
X-Received: by 2002:a05:6820:3404:10b0:71a:c9f5:2e01 with SMTP id
 006d021491bc7-71b39379408mr36809151eaf.2.1796130192761;
        Tue, 01 Dec 2026 05:03:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba36e355easm14780595a12.3.2026.12.01.05.03.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:03:11 -0800 (PST)
Message-ID: <6e93821d-b095-4f1c-ab0e-b9d1f66c64e6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:03:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] arm64: dts: qcom: glymur: add LPASS macros and RX/TX
 SoundWire
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pntrkE4rtD_lbE2OjQQRQK8LApmKY40D
X-Proofpoint-GUID: pntrkE4rtD_lbE2OjQQRQK8LApmKY40D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXzNOV+UtWrg+o
 kggROM2OIoRj61Uietw+QlDWl5GeCV1UIIrrrQlfCMMfeehdDllTKhXLxuHd6Z+sSerQql5zomH
 vcSuE2LHi7u7j5jMCOqvcq2ZfdnOCX9ER99FmLr+Po1gQ1A3Kj0ZMtzXBYzJihJAltxavOKafeu
 RKGSrvD5hOhZJiyzmR9SBR5PH5i0LMXZlMEvX2W6LG49dhSAziHHW6Ne0THNXcOu7kauyO6S8Ss
 iRNIenzIH6hPgr6bpLfz79lhLGu8qjGVn7EytxQVQ3lEVhaH8brlZu7Z6JgRkrzNI9z3PmSwrPa
 Tr9MZp3KvTDuaqSxT2LPQnnQuoYVrbdD7N2ibwlbms2CwHlG/8BPvvYLwqrEzfZh38ZpgWRznDl
 OhIA2fzGGZFWk0tiZ8+/18J6Xr2ctCfcEmqdaRVl47KJ/iEkLCwQOEkCZYj1esBXn0a8DHIvVmY
 ANeOswlDMuwwuNoPs+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXyaSW7EyoauvC
 IBhY8NCuxJ02Q0zrru8+jXhktyyG4zDR880Sht9tCVBN9oonh6aAfWjJVh0iYx+1bAMBSEY+CAY
 zkm3dOsqthOzXgc6WTQ68IUY7zfShjo=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec592 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=yTDt9wlbDo4IZDgJe-EA:9 a=QEXdDO2ut3YA:10
 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051
X-MailFrom: konrad.dybcio@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 4GCID7UG3JAPUHXMXY46TVMKVVXENBXJ
X-Message-ID-Hash: 4GCID7UG3JAPUHXMXY46TVMKVVXENBXJ
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:23 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/4GCID7UG3JAPUHXMXY46TVMKVVXENBXJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Add the LPASS pieces needed to bring up analog audio on Glymur:
> lpass_rxmacro and lpass_txmacro codec nodes, lpass_audiocc and
> lpasscc clock controllers for the SoundWire RX/TX CGCR resets, and
> the swr1 (RX) and swr2 (TX) SoundWire controllers (disabled by
> default).  The swr2 port-shaping arrays describe the WCD9378 slave
> topology shared by all Glymur-based laptops.  Boards enable swr1/swr2
> and wire the WCD9378 codec on top.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur.dtsi | 100 +++++++++++++++++++++++++++
>  1 file changed, 100 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
> index 165dfa11f17f..e3bba14bf36c 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -9,6 +9,7 @@
>  #include <dt-bindings/clock/qcom,glymur-gcc.h>
>  #include <dt-bindings/clock/qcom,glymur-gpucc.h>
>  #include <dt-bindings/clock/qcom,glymur-tcsr.h>
> +#include <dt-bindings/clock/qcom,glymur-lpasscc.h>
>  #include <dt-bindings/clock/qcom,glymur-videocc.h>
>  #include <dt-bindings/clock/qcom,kaanapali-gxclkctl.h>
>  #include <dt-bindings/clock/qcom,rpmh.h>
> @@ -4669,6 +4670,73 @@ q6prmcc: clock-controller {
>  			};
>  		};
>  
> +		lpass_rxmacro: codec@6a70000 {
> +			compatible = "qcom,glymur-lpass-rx-macro", "qcom,sm8550-lpass-rx-macro";
> +			reg = <0 0x06a70000 0 0x1000>;

Please match the style of other nodes - 0x0 for zeroes in reg,
one compatible a line

[...]

> +		swr2: soundwire@7630000 {
> +			compatible = "qcom,soundwire-v3.1.0";
> +			reg = <0 0x07630000 0 0x10000>;
> +			interrupts = <GIC_SPI 761 IRQ_TYPE_LEVEL_HIGH>;

My robot claims this should be <&pdc 16 IRQ_TYPE_LEVEL_HIGH> in case
we need to wake up the system

Konrad
