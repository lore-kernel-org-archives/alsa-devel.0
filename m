Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32916606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=tODRoRX8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6JEY/3b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d5gaGkKx
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C2C7B60651;
	Wed,  2 Dec 2026 12:01:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C2C7B60651
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209277;
	bh=OuSxTYuai4BnS3YxpoJNo8mDkt5Kfm1wORFlXIC6AVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=tODRoRX8Q4TsMxrOb1XX0vzTch3Z1pug7fPFlxurhfV8en4ad7b7x9NZKiu0Wuscl
	 nYlt+l+7iDEqo9l8v7Db3/M7GwtngsTwngitSTTQGKk4dFO5NInDGPmCD0vaOIs26x
	 3VK/1ADHyMwCrxnhfMEPWRtq1n1hoihJoT1Hczsc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 43101F89E57; Wed,  2 Dec 2026 11:41:11 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4D17FF89E4B;
	Wed,  2 Dec 2026 11:41:11 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 9551EF805F4; Tue,  1 Dec 2026 13:48:54 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129320;
	b=MhK7Wp87c+O/HuJ1G+LRFhh0LOPlz1D3TEh16bxcjJjM6jY5H64oVHevzKfBkO3hSgya
	 7m7+fSXhjcho4Sv0QE3slhQ74jOjvuo6pvVMlx8hxHJm49TeE+kEKOr3f6dlUPZLzdTXY
	 l36Lo4NeOgFNReWnS8gOanaXEhy1ZoBLT5DSrNAoiT+nkViCKnFnNVKVm/hCVsA4+BJVx
	 /aC5jkaAfgBB+yekYXtRjqmS5VT7TYA5GI1yZtw/xuobh+aWeff4YL1LwPaYdCqcdajQi
	 +ZPxiYziGXuH7881meHeCK8jAuSLRIk8Cb9ooNTTKJX1KacC/XFrykXe82RK0ubGlZw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129320;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=OuSxTYuai4BnS3YxpoJNo8mDkt5Kfm1wORFlXIC6AVo=;
	b=Pa7bZ/cxp3eOyUrdOgwXvgQYpzKrU3Dzc29uyJo/iDq8hkfRdKkYGuJAmSyzVatMD3IT
	 QPt6y6FXMdPbfJ4TCoHFfPEGCWAcqSKcTKVzEx2Nfw9GIn1oJQp866s1r0kWs/ffN/dYG
	 mJ+LW0lhmDNlHrt6hkIiH9HL/0ZRvL6D63LZ+upKK5dE8e8xMyrBYcXZmbn3Yz827xh6H
	 XBFGmPLs/0VTOW3rdFa+goULVMUn3BK7RpM45ZUyZDxzdWJQBrwPWXxUJAT99fI6wz/y+
	 yVQHxqpIRLQEeC43AhLCKrYqzsNxFP54tkvry/6196AM7rZ17enwCN7NoAbWf7lDZmg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b="h6JEY/3b";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=d5gaGkKx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5B674F804E5
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5B674F804E5
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=h6JEY/3b;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=d5gaGkKx
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQHlR827491
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=F+L21FTarZ4
	H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=; b=h6JEY/3buUS44Ngdgw5VSCSb4Ao
	oEB6TOSXPAcnd+xRirXzv19PK7wajkvjFcn89R5CVDkWNiLQmWfwc/XA7FNktDs4
	ig5xknN/5/ZQGlD0iaxoV3dhlHOxkmmJfWKgOMiZhu22ulE7WfXG3MUx/aF8eWNi
	uybdp/oI8ZDxxPNe3izZ1knmysHfITTMgIKdTGafnFneMg8b/8ruUDHHtUTUtuaf
	GNi40OXAdFf2CodbAaMYX1u5CFACGdwrx8hx1pHxPHfZd7+SIc4ZB1MpyotpcYEF
	V1GkFzIwgnw+KogBePuAJxEzy5UNuUuVXE1ZCrzcj1zHjj6oyojkOlN02Iw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts22a6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-934963b2bc0so2007575485a.3
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129316; x=1796734116;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
        b=d5gaGkKxC+TtusB7m5G3LGhTJvt1nHcajfuIiou7WhNvM6rfGOHlcgE6zGI2M1FJLp
         Cz9URMOCtZ7TSaeBChrVKOiZVCfy4aKg6r5PPl4qlx39YaQa0FZRAE9NpJcQXTD3DU90
         yEPYlaVmLnrBs6O77WqhpKM+TwUlT3Ne3unb3e/LX78qhSVC8RbTQQ9VupX+1+tuqPAE
         IkbXgEAi4A7Bla0ojrbPupzdDwqNAo0kuVvq5/yyO5PCaAUkKmzk1GC6Lu9+3vpCL/7I
         V3meZiaWT8ByqVRMlaATMcY5TIJVyKxGwBccU1WaUp6lrXCBlbaHkUIx5lZuSKYgj6vi
         3GPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129316; x=1796734116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
        b=PKRz+0lvGoyGxn5J/E1NZYY/VlEu3V/VKp5HeCjzaZQCbPaCiU9A9WBQhM0929mAQ5
         1DnzR+j89jFl7dz0yl2CXUwrw6ZxIAaFM5xQpUdJtuzn3vC5J0iEvnb+/aJzYCU+evwr
         CTgOR9qf4usPfB0y1XoVr9zxVPpg5ERHy2pkeNk0pYgCO/NQU4ytZ5COTyfpYIr/A0V5
         0yIigYvzk5ZUEuXN9CVUSCYfvQhb/GVVKiHAUUUMzIFgkqMDhyqujOhxSHL0y3J994Zv
         6xXXLGiEKkfOqWiX3Pr1GhnjVQSJ2ITfYcDsk3GtVGIq1nuxvffssFqQZ7x8utZU/+Cg
         rJIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGUwgNLHHNMKdksXRW9n3blyNs+yt/Wx6cbMrIa5+jMGj3A7ZLoS9UEyYCzeERC3ZFWUbfByO2ggPEz@alsa-project.org
X-Gm-Message-State: APuU4Z/9B8rG3JV8dObfmFAsIq3grRWpdbMlP7Tn1jqqVCQkCJuLdNbA
	BxuUhb06l99rSq8GQ2NiyyFnyYV7wkKMnfSXwxF+F/G5TA55h9yh6na1JRHQktOf3cZnUTokaQQ
	gqpM1wl4nX06S5Yzd9wnJsXm6aNrDz3ZS00stYJ/XozncSRMqI64AR8wIKZuYSNAK2Q==
X-Gm-Gg: AZFdTZfjktZ88x13KEj1FdpZoaGq5o/DtM4OPcFphbn1/STY3j86vFOHgHt+fao2rb4
	LgPpJJ7FhFU3t1cSXtyyuhRaV8BkwCW7RAo34uvAl/53e3adj7rzPEDzdb4CYAS0sjOgMCrvnkm
	60Bp2EaoXrxeV2GNWPYlRMO6bRyqxfvKFRcggYTguu7Wa1rkP5WRZKf8QSa3X4Ot4XM3RFbg61A
	b2sT+SGGKEX9xUEpSqPaRvZNzTC+BTNFxIG3Xown9MWZMQgA9yh2cnGiwK33trcDw3jHKs6ddod
	ItX+m7ROMJSpq6xeDoDW/tIq9ZtIpGty6YrGEGU2fJJ/SqnfY8fnaBT2iMtqL0gbdSpVybKFzjZ
	gziI8QhfIEMTKZju2bCSSG6RLK8OLeASvVwaFYgRUZTmy0dzxdzdZDRQtTzEDrzHa
X-Received: by 2002:a05:620a:bc7:b0:93e:c12c:4402 with SMTP id
 af79cd13be357-949bac8ad54mr7223440185a.79.1796129316317;
        Tue, 01 Dec 2026 04:48:36 -0800 (PST)
X-Received: by 2002:a05:620a:bc7:b0:93e:c12c:4402 with SMTP id
 af79cd13be357-949bac8ad54mr7223435285a.79.1796129315810;
        Tue, 01 Dec 2026 04:48:35 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:35 -0800 (PST)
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
Subject: [PATCH v4 20/24] ASoC: qcom: x1e80100: carry WSA VI feedback on the
 WSA Playback BE link
Date: Tue,  1 Dec 2026 12:47:49 +0000
Message-ID: <20261201124753.196748-21-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5LbtgHCVFcQa
 VeMCNu2LBvBD0aGs8Fp/X5ifyuKu1ffFBP2VkOeyi9j7doy9UdvpLhGe8Fjk5QCaY3RhzFF+HEx
 9F+P6opSf/xY83UyaF36Ua3RM1D8vpTiMo+5GbIVw17tp9EIk19CQmk8Ie0XkpJ3zNYna0uAILl
 D7Q1mMRCE2jqhPwVrMaYpejRnJRkQFkqPA8sa/PeSZMyxuljUkax6kIVL3NgthIW+Q1q8zfwpbA
 Dxxg+VUednwYTFv3vld3S6GHtmdI4cLIVk81XxnsJYkfEaJ08u2HXbY6bD7C00nqW1+B2jAz9Df
 TPOz3WXLA4qqu73svxKQUO1h7aXSge7n7p2kdub3M6uMn0UtG67VDN8jDNcHHj1JxyB29SgLyD/
 PECJhEACmzknfxKKnbO6V1xQwMNsmtN+9LSQ9F2b1zPhc5jtffoPoLmvVHmhMX3e/3qe2Grmi90
 W3VX4CK9jM0WXP8eAyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXye3XHfhi3Uhl
 Q34KKKPhDBxKKCdTvMEI8cdyQpt+Q3DvajhT304HVMOS5K1+oOB/jIfsH462mJ9b3eJM3/Hh8IW
 lLGpcmPMGFvextsLQNJIPxsWK1c0X/M=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec225 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: G5bbMj4LIoZ8YNecPQp_hs8iCXC6aFOm
X-Proofpoint-GUID: G5bbMj4LIoZ8YNecPQp_hs8iCXC6aFOm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: WVUE3R54ERSVJ22OFSXML7AFGQM7M3IP
X-Message-ID-Hash: WVUE3R54ERSVJ22OFSXML7AFGQM7M3IP
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:58 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WVUE3R54ERSVJ22OFSXML7AFGQM7M3IP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Speaker protection needs the WSA V/I sense capture running whenever the
speakers play.

Set multi_direction_codecs on the WSA Playback link so it can carry the
VI codec DAIs, with a params fixup for their 8 kHz, 32-bit format. The
core's capture stream events for such links power the VI widgets.
Nothing changes until the DT adds the VI DAIs to the link.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index c927672eaede..3262fa39ceb9 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -6,6 +6,7 @@
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
@@ -85,6 +86,28 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	data->jack_setup = false;
 }
 
+/* VI codec DAIs on the WSA playback link run at 8 kHz, 2 ch, S32_LE */
+static int x1e80100_wsa_vi_params_fixup(struct snd_soc_pcm_runtime *rtd,
+					struct snd_pcm_hw_params *params,
+					int stream)
+{
+	struct snd_interval *rate =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
+	struct snd_interval *channels =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_mask *fmt =
+		hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+
+	if (stream != SNDRV_PCM_STREAM_CAPTURE)
+		return 0;
+
+	rate->min = rate->max = 8000;
+	channels->min = channels->max = 2;
+	snd_mask_none(fmt);
+	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S32_LE);
+	return 0;
+}
+
 static int x1e80100_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 				     struct snd_pcm_hw_params *params)
 {
@@ -181,6 +204,20 @@ static const struct snd_soc_ops x1e80100_be_ops = {
 	.prepare = x1e80100_snd_prepare,
 };
 
+/* True if any codec DAI on this link has a capture stream (i.e. VI feedback). */
+static bool x1e80100_link_has_vi_codec(struct snd_soc_dai_link *link)
+{
+	int i;
+
+	for (i = 0; i < link->num_codecs; i++) {
+		const char *name = link->codecs[i].dai_name;
+
+		if (name && !strcmp(name, "VI"))
+			return true;
+	}
+	return false;
+}
+
 static void x1e80100_add_be_ops(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *link;
@@ -193,6 +230,19 @@ static void x1e80100_add_be_ops(struct snd_soc_card *card)
 			link->be_hw_params_fixup = x1e80100_be_hw_params_fixup;
 			link->ops = &x1e80100_be_ops;
 		}
+
+		/*
+		 * The WSA playback link also carries the VI codec DAIs when
+		 * the DT wires them in. Only advertise multi_direction_codecs
+		 * then, so stock setups without VI feedback do not pay the
+		 * extra TX startup/prepare path.
+		 */
+		if (link->id == WSA_CODEC_DMA_RX_0 &&
+		    x1e80100_link_has_vi_codec(link)) {
+			link->multi_direction_codecs = 1;
+			link->multi_direction_params_fixup =
+				x1e80100_wsa_vi_params_fixup;
+		}
 	}
 }
 
-- 
2.53.0

