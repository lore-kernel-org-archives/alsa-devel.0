Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BC8606A32D
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RPxHFgja;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JR/2Vh9a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4iT9xGM
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 699EA60796;
	Wed,  2 Dec 2026 12:02:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 699EA60796
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209381;
	bh=jLrGSCO9/UA7TaTaqkwfxWWtccN0OPlWTr7/gHo5YSU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=RPxHFgjanBHcSGIgSpNze/z2HJDv3Rs109Kdsk3ynaNiV/arpNOsfvxHuptkFW/UC
	 QeMZbra+ICsLoKeXmLjLuNWA95SA8//h5FfS1uPRLRrN308TS5MMLghE1nGyrwLIGu
	 +sZl8KSdgaIrRCH2hBLiDlYLd4buw3enr5hRUtwQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A53D0F89EED; Wed,  2 Dec 2026 11:41:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 34A20F807CA;
	Wed,  2 Dec 2026 11:41:35 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5E3C6F80537; Tue,  1 Dec 2026 13:52:14 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129532;
	b=gNaWIGcfyS8fL7KPWiC+j4BsJDK4hNntvJkYlRZ8lEVx/cMdtk4Lf9pfIas1mA5VrF1X
	 jQ6p7gThJPEfUVLGeNIg61aZXupRVWl9PSIm5AqeZsh/E6STX/5EXbXFPugkVef5McEDE
	 d21kiIJqQb+UxbWgWL8j+/h3ijVy3kiOQNap8UK6gDX5t7/1e0oIIZZiP8PHzXtnsVDLC
	 VleGyBZYVcsn70gKkhA+IZMPviUeTbj1m7ieQVj2FO8vcnBoJz40CesISg5QjlU1sGZGE
	 3Uwxfai21CymHbF27hupcckNOSdqJboptHgQ1xuGULVMHyyzxcV75Trvuyeab/BgGvA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129532;
	h=DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:
	 To:From;
	bh=jLrGSCO9/UA7TaTaqkwfxWWtccN0OPlWTr7/gHo5YSU=;
	b=N2QcKhW8iwu7Eg9CtY4NWhtZIKaHI7TCnYM25GBB1e8HTaMaHMsIb41kMxQ75fs/FqeG
	 yalB+xQQu1g0oV99oinHWoBU8uOPE9U68m8odv5IwsuqhydYtcdJe3ladNwfDcr0Hn/JI
	 NR5bNuQdW6bI3T2OWxhz/rFoVVKo9GUgkqHMMtDk7dekIBLlv70dHBjMtV748Qe3CLPz/
	 B4af8Dj0T9/C6uM7abE/zcpsg5ZmdhJiE3aN6XYgN+d2tVxI+UjqLIdIohS/5m4PYpzIG
	 YL8DP1y8Kro5FmCECkxjbkItTTXOtNFnsoXwB2/BoC2xn4NMd4+8emPAwzhfSLkZ6UA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="JR/2Vh9a";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=G4iT9xGM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 40F9CF8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:52:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 40F9CF8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=JR/2Vh9a;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=G4iT9xGM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQ8gt1099055
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:52:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=; b=JR/2Vh9aDVz1Po+1
	PCx77awCUvdappWvwsW48tOM/QdGQLw236o/YiG1B4kpbO0xhXv65dU/XB7zjLdE
	bzY8aOc6dRjJyYJWZag/USxyG2dfEQkVeaQLyXfOhphoOUZdXP4Ax/9Ad2rp9HFl
	V5WkMTs0aHS/mnik19Jb0kGW9LfNipsE2NoaNkgWvDaQfFCuxsDMmXMrSFku0Mj+
	lZe8qI0fI7snNa47EkHCRIK6OwbPDcZ1F/ySpTTBVE5YCHfWmYog5yYt+/zbx1hf
	Z3juFDt3dqP4S1hVEhMuVNV4I8k3bl9QF9OvevB1J8zEAa4OKB56hgIq+2QdQCVa
	Jlp6eQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg91ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:52:08 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7cc0ae52207so411720137.2
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129528; x=1796734328;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
        b=G4iT9xGMjH7ZJ/7REaUyM36SVYOBPTJWnFFp0tAZ7lPEdxbnB55HSQQ3uC1aCAybfG
         Is8bL235G+BWSQhtZ2jpSrr2jDSrbNlHWlDFUclhA7v1IwBjnsoeQb1QaRmMO5T8P35r
         lTh3YV0iLTdjH934dWz8zAz97vY8OL3dGhTdmonCyFiLlPG+f50FTNtw9h1QX36k4J6O
         ObS0FrLcijD3I/2yZtEURpKHDGnkgGjJe0XprCznxnQ6Q5uU4imaJ3A6XR9yndTOqop3
         TkboBMhnbUXX341On/OB1hCRGDenvCJnN341re7kVUyUGrO7Wqt5JARZV5izQU3qQ+Hd
         5Rxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129528; x=1796734328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
        b=JkPEgH4TrFxJFXqIQpjtlBGp5RE8TSch9vdlhLKjtodZ0m3uatT0cEkTZOjG2JUwep
         ArHTkilV4qyGhymnvKvJbo/mSeb3QaeG7TWUxRdP8OtjQ1ZRgUaAdlgJkaJyLTpuuQPN
         p0EPV0UjFTPHuoJt3e3euXpFXBOg/tGQED/MSNyt30g0IZKX0fG+PbdaiaoAHw0D6DQl
         HOx9qxXrnGrPHjANGZDUAPRiq4VtAhr/FRTG3uxHtnQcodXEeATHcY/w2LalLI7iFlpR
         nh5sRFC9JHreEGcdK1oyfbp5tkH13x6aFQfd3Fz9EXuwzAgw41OsaXBXCUXoi/YNjl2b
         2IKw==
X-Forwarded-Encrypted: i=1;
 AL+hErFN4YeUbrN+sZjbbW6i8/r/vHIj/cc68GMRzSMvHKGWVVYRDb8fNJRAx5TEGToPn8oucxJL3jY6rkG7@alsa-project.org
X-Gm-Message-State: APuU4Z+umBltBDssk1cRW75WdqTVwzRvVDZkC2d91yxa9W/rClqhqpE5
	4jY7N50TD08DOrBUSISyErjU7W+rNfdc07ChO1LfqK5FmrTwbsNGSBKHZiD0jC1g7bTZrk5E3y+
	znti68+5eS2Dh8XM2fk8aIuA0uhs5IAwsWwXnfDoOv55cqGAsr5U7QaRIq2UxjA/qEQ==
X-Gm-Gg: AZFdTZcXV3rwPJwaPjvb0aCXcmfFblpbjwbpRzT70xiZmaGJeUEam+WU/oBUA1pQFB4
	T18P96gLsPiXomNvz5DF70KO+lW08LEn8b6pKbizu6B0ru5JFLYfjcEMgVbbHkjW2qxFIKkVOSl
	7UCzEM5plL0GDRRcFKzblzS8P959CVKYKKYewpOhrWBIIv7YIfYqZ5ka/MUwtknJXxBRnib8brU
	gisvFGpEkgPKGhO5bkfNvCJxlPHeNeLU7zCa1QEeivP1qOGYcee25OB/ZqpwzP2bHZpBekNYU4Z
	Xy8xXvVKUoS7ulcu2xXylPyUIio8g9U9K70HDiL1xbF/X+1QZFjAGl6FsCcqgJrobAj3SOankPR
	D9ty06QWFZmFwZS2wxS1qti6uopkeckFA+/qMcxwqlTDrqAbOTA6VXWev0IEhItXYHJUtgw==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id
 71dfb90a1353d-5ee8adf2d02mr25521706e0c.1.1796129528314;
        Tue, 01 Dec 2026 04:52:08 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id
 71dfb90a1353d-5ee8adf2d02mr25521672e0c.1.1796129527739;
        Tue, 01 Dec 2026 04:52:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513aea6e29sm1232693566b.43.2026.12.01.04.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:07 -0800 (PST)
Message-ID: <bda97e0c-2fe8-449e-9c73-1951c03fcc13@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:52:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] arm64: dts: qcom: glymur-crd: enable WCD9378 headset
 codec
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: OXiFJnA3gQgW57wbkwHRqdAIQqHiztBm
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ec2f9 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=DS-4lZ_gFZ0KjRYaRKEA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX6mlwElEnN2/k
 A7tW2R8q00fHIHWCPpvkt0F0jSMPU0R2i3tSr8swu9Z0XsgCnz2ZOLNbRzuKD/Q34zCjfOISSGC
 lq73Km7+cpCBru2anx7A8L1CfQsQG/sxv2yAYLSmvpEFFyWEtKhYISs5CZz5Rf74t2cdwantwns
 kah2x3lezWQ/9fCJwQs1QcKLs/OUaG+fF83tOmi+UnO0jVwRlpOz/0xb1hXJMIYaS8U9Vd2aCkv
 StcRAqFpQuMk3w6lX07fIqRwQmt+MCX9Gd1h3RP0aWxXbqHRxGCp4tkXLpJceUEOGFrUlR3k8CT
 vzqunW00xTi4AKobSGza0par9ES7/U3HnaprVImHiIEpSdHiO/dc0xcXYuC8L/IdDOfzi3aGBDj
 zBpBiwVHwRuGMDLIHLNLi2s1mkliairhyXsHTZ5539Xljnk9/+FkD5mkk5DXNIs1yWogE3q7NAG
 79ENjkvHsoKgioCFd5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX0RjzJ2C5YwrU
 Rdjtvk/d2SBTgf8UBMf+XYM1zzwT8viCN32D5EXjAIKmSzm5zI9O/YONnPNrdP4AOoCWtrKR+W9
 DuNbZ/AHuXQtP2LV0sys1p/OxDik1i4=
X-Proofpoint-GUID: OXiFJnA3gQgW57wbkwHRqdAIQqHiztBm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1011 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051
X-MailFrom: konrad.dybcio@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: XVT22IO53C2WVQHJIVXMSBRLNR3X5DC6
X-Message-ID-Hash: XVT22IO53C2WVQHJIVXMSBRLNR3X5DC6
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:01 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XVT22IO53C2WVQHJIVXMSBRLNR3X5DC6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Enable the WCD9378 SDCA-compliant headset codec on SoundWire.  swr2
> is the SDCA primary and swr1 is a DATA-only multi-master dependent
> (lanes 2/3); the WCD Playback and WCD Capture DAI links run through
> the LPASS RX/TX macros.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---

[...]

> +		wcd-playback-dai-link {
> +			link-name = "WCD Playback";
> +
> +			cpu {
> +				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
> +			};
> +
> +			codec {
> +				sound-dai = <&wcd9378c 0>, <&swr2 0>, <&lpass_rxmacro 0>;
> +			};
> +
> +			platform {
> +				sound-dai = <&q6apm>;
> +			};
> +		};
> +
> +		wcd-capture-dai-link {
> +			link-name = "WCD Capture";

'c'apture < 'p'layback

[...]

> +&swr2 {
> +	qcom,multi-master-mode = "primary";
> +	qcom,multi-master-peer = <&swr1 5>;
> +	num-lanes = <2>;
> +
> +	status = "okay";
> +
> +	wcd9378c: codec@3,0 {
> +		compatible = "sdw20217011000";
> +		reg = <0 3>;

The unit address suggests <3 0>, but I assume 'reg' carries the
actually-correct value

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&wcd_default>;
> +
> +		qcom,sdca-compliant;
> +
> +		qcom,port-mapping = <2 2 3 4 5 6 7 8>;
> +
> +		reset-gpios = <&tlmm 191 GPIO_ACTIVE_LOW>;
> +
> +		vdd-buck-supply = <&vreg_l15b0>;
> +		vdd-rxtx-supply = <&vreg_l15b0>;
> +		vdd-io-supply = <&vreg_l18b0>;
> +		vdd-mic-bias-supply = <&vreg_bob1_e0>;
> +
> +		#sound-dai-cells = <1>;
> +	};
> +};
> +
>  &remoteproc_soccp {
>  	firmware-name = "qcom/glymur/soccp.mbn",
>  			"qcom/glymur/soccp_dtb.mbn";
> @@ -961,6 +1034,14 @@ wcn_wlan_bt_en: wcn-wlan-bt-en-state {
>  		bias-disable;
>  	};
>  
> +	wcd_default: wcd-reset-n-active-state {
> +		pins = "gpio191";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +		output-low;

Drop output-low, the driver will do this for you

Konrad
