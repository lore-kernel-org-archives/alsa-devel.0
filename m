Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008CF606A339
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=NwQ5u18y;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h5kBgzxV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4bWSYbb
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 61D8A604B8;
	Wed,  2 Dec 2026 11:48:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 61D8A604B8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208497;
	bh=coiOixRKXZmkIHElq4bo+CbPqfvhr/eHkHtwanZFuP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=NwQ5u18yUkdkZYi5/ljFQXEBGY1x5c0w0VAH/XmgAPgh6I39kp0rT/BWVp4da5WSz
	 vwAiXs642yKu/ECMdqHgptGDDlfdb6Nmk2F9chBpMCvlxYECDOkF7i5vxXiRiIHkWF
	 f0g2ZUdOINVdXhrgI4MidsYgF82DJ1C6WSJsha4U=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2B265F89A00; Wed,  2 Dec 2026 11:37:24 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7D231F899FC;
	Wed,  2 Dec 2026 11:37:24 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 97AF7F804D6; Mon, 30 Nov 2026 22:23:47 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073823;
	b=bQSaAomGLhJbD02oSPse9SfHNgo4DAh3dSQkiNdUnPqrC5VpzTldOFqd16jbD3U26irr
	 DYGHZTuCS9d2rlHdRn3iFuvR5mV5MzXu8m7dxK1bVSTmZN/01rt6a2wBUvBhBQICybUEM
	 v+O7sSrJHnc7IAz0a6zNszxjEmxeDPUqvL5ItBwIhGnSM7ufgbtJJs3QxQ4I86KJECgKi
	 Fm3goHTa+e+wq93CCGLQYR07WNbTAMeUXumHMTM9/usCTVAPZioZhqM2mTTs+D9nm40rQ
	 YpcxWZ8d9LSzYqigEwFuruhU/c0nlGMw0MP6c6wA9AX6ohSjlzlSr/qmiATWj9QjXAw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073823;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=coiOixRKXZmkIHElq4bo+CbPqfvhr/eHkHtwanZFuP0=;
	b=g8LFuWQSUwDC4pXZhYHwi7yM2Oi3vOHO2bf5mfOcOo0MbhTwHL9Z3Yt5fLgx3JZ6yv4h
	 bZFyDF/4NvbuXBEimMG5wP2nV/g0slBdZwo/BQLWZdoCyR88aNzCUDUkaAo9GDIBMGA/F
	 tH7fGOo/bHt7a7+VrZcq39HiBxeJgBiwnvNsqRaKtY4wXnRsX7lJNdWOm9eiyQhVgUfcz
	 QUCKVrYfLITVM89cS2Nnmfe/7HzRJRqnwaCBLhGZi8hXXdwvK339kPljWlZp5wRoV65vZ
	 Uq0t8SLfIAJJMSlcSdO3srOyTJY4TZUEJn3ftXDJ2+tkvMpdz+g+o+aIYKXlSusC3dw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=h5kBgzxV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=S4bWSYbb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DB56AF805EC
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DB56AF805EC
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=h5kBgzxV;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=S4bWSYbb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQAAS4082904
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Xe9mNmGNVrg
	K7uWOt7PejiC56UqOuv9iVTxY26r7kf8=; b=h5kBgzxVuLNV5G1urf2A+8n24Au
	KCgHySglBjKKgUUsIeBN9/6YPF12Ssa9v6UDZ5LTI0oZYlxnklln9QS/YoFcnovs
	luO4XByGU85VqRxxrmjGQ1PEXmPr/nAt2itaW81YHBUJhoWh0+hq/9km6/QPVcmJ
	MRXrQ5/l6WypBVxHkzg+pbYkMzGx83BuUrfEyt1QYihush7Jks+zxPD6NA4EK1FL
	+aW5OYJL9DVQNyJKHUAfNOymjlHE3g4Ej1wtiTkJX7qcKIChfTJYf2CRQFsoxUQz
	NCAg9NNl0Eh0AlSUVd/gAoeJVAwenGxJXm5/2Lcg+DaxKdBSUvTvk3xNorg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda8m3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-949b0d322fcso171419785a.2
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073819; x=1796678619;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xe9mNmGNVrgK7uWOt7PejiC56UqOuv9iVTxY26r7kf8=;
        b=S4bWSYbb0A0vi0IFZ8tsGPg78y49hJSQloxTZH+AlfTH7/XT6BUy/gmGNxcWImTGuG
         hGi1YeqXtiOmyTz9zwJMeTBrJhJUE79c+SdbLomgsoEw6+LLuGfMUWy33yeGtXBetyZR
         vewWn4zwXtPIlopIxuPEqfN93XsTrmQ9aU9a39KLpeRb3U6Ze93wQlJRYgFa14eilhez
         ft069nqCyp6MgjbcRhGLC4xbFNMc0NfGn6FdyvAmI5IUOCKO1vO40bYcX0V7Yr3stZbw
         TZbwO6H3q3Lu/HnrHa0SR9jOwluDZeng5xWXY1HQmWkCPLTztJBBz2lk2EyFAAqbREXS
         G9Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073819; x=1796678619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xe9mNmGNVrgK7uWOt7PejiC56UqOuv9iVTxY26r7kf8=;
        b=gq6gWMR26F2y60EK4aFdjuvluD7t+W9H6QU7Rcu/fnFqVQaDMVn5/HtrmWtyThwG2E
         rT2JjwaKKRO5nvTrg+1pWBKAaN2WPuCxMNtxEredOUjHeUHUxiIFR4+07oknTb0Yr5rv
         HOzZuqtyaIcn14kX1WfgICGyXBjYB3OBo0mSe6QuQvNcVrY+VBcBgSD4AndZzpRrt+l+
         h2WpLJ8rVamV7I3KJzmehpMOwLf6/flSlMmGCcYLWGLj3GgghWS8dbQAoauxldLycdH8
         Wu3k1iPl61RrB5F5cKM/H6W8V7YvcUyk+4NQ87/R/9O6KoGlybMYMuTR4p4z4RfvH4RG
         O4+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEMM2/Ifh4mkbucrjR/sy0wKWxkYpOw4TXmcOkp68r46JRMtngzvnulR2r9TKIfBcYTlFfr9/GOOA5d@alsa-project.org
X-Gm-Message-State: APuU4Z/+zuQsJMZKLJe0XOIDguXFSfT9MRNz2InGw2VAQ02P9emaldNY
	vGnPkvUYPbYKJ4/qvJT4Ju6v5h6vrjEX+W4T4sHfW+sPreBQHyBk4/JygkAwzHbbnQ+7/VAkgkg
	J//uBFc78zsgZGNfnrvJ4wTIYmq5H1h7Z71SOocENBCT87TIK8EQX5Y+ScI2vdXb+dQ==
X-Gm-Gg: AZFdTZchaNSztpkBqXZvVH8fj2OB5K6MWq0qxgxE9wG65EsjGfPYUlK+NVn7Yy0f9Xi
	uR5jnfKyvTjzhxhFg013AkqwxjwQden7V580N9mgXAiNSrhpFJeGywHczvF3hQSSm2HZvAhqxXw
	/Ue7fOqj6ATwoFXpXWqDflKF4K1UCiD/xtN1kEyJUiqd8auG+33Dnhb636Z179RwfuvbfbI3N6t
	Zbit9bs7xZ2YF74gFdeKu6vrT2+cgZupBhqKsJLQSb7acBZQ4uF432FJYtlkaWKXsS7+J2H9zo3
	fOnKa+PbnEpCvyKiG+VSv9Zx2n6i4o47LZI1pnuNzzIw4ic4rc1xRwzWOz3PiidYD8orzf9v/Ib
	t9/XMH6zVE+W3kJpeDHq2HJcnJYJX3r4x7V9QyyK43EaY3M3J3+QzfW0U+TO/eGdp
X-Received: by 2002:a05:620a:a8d9:20b0:94a:86a:4968 with SMTP id
 af79cd13be357-94a086a4dc6mr2491679885a.24.1796073818862;
        Mon, 30 Nov 2026 13:23:38 -0800 (PST)
X-Received: by 2002:a05:620a:a8d9:20b0:94a:86a:4968 with SMTP id
 af79cd13be357-94a086a4dc6mr2491672585a.24.1796073818192;
        Mon, 30 Nov 2026 13:23:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:37 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>,
 Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 16/24] ASoC: qcom: audioreach: add speaker protection mixer
 controls
Date: Mon, 30 Nov 2026 21:22:50 +0000
Message-ID: <20261130212258.7376-17-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX7guVPVcfOAD5
 8/ibhO4qFNKoa70KkJgfUyJwcw6xh1CA9gwCibvbZUqY3Vp96ih5JpyCwBGJ8LIJRzVvvR88cmD
 RGkw3vuHK6e5QKME6m1rr+OJLZI2kFc=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0de95b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=U_FWf4IRJOzsE_kR7ycA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX2+IONYfJSkrO
 VOyeKL7x+kAXxcTctaM0qW3p6wxhRa8W04AcTDa+wPPcVtJdUfcG5bzNimESDCn03tbv1vwqbRS
 jGWJpyiYRMZrU23U0tfAKySKpRjmTBd+cCCff7yKm8MrwjtO3Oceq+rz+bdBgkmhctz1d9OlpKD
 T1SsFL/quRSUBkM1CrTD34qvE/n2WiGm38tKsMNm6xwwf9G7uz//ZikdA1PRBrKA4CfeK9f69fO
 USZ+Vek0H6cQ4e3dfBwoDTtzlJ7KASx3OxkbWknjEB7U0ZliDIY4mDLv2AJQ0eCpiHAKG65jqQy
 aOQSJIDrxGjQXZsO0dayG5nrr0FJDw+KXw8dyiOSlZA88d8Yfe+UXwQDCP6AAqiF7rKLB6RhpBr
 gI71oBq+oHheRS9Xo5UMqeVsPjvu4md+fQLa9s57JFacimutmr4LU4t0AE1Wrz1Dw5gSi5RUSTP
 FtsIe0aMjuQHbrI6wZA==
X-Proofpoint-GUID: g2rQKHtNR4QfCCj5042LDmwJisbiomIT
X-Proofpoint-ORIG-GUID: g2rQKHtNR4QfCCj5042LDmwJisbiomIT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 54XVOTLKIT63HDOO6PP3JZAKPDKIWVDG
X-Message-ID-Hash: 54XVOTLKIT63HDOO6PP3JZAKPDKIWVDG
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:26 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/54XVOTLKIT63HDOO6PP3JZAKPDKIWVDG/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 75 ++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/include/uapi/sound/snd_ar_tokens.h b/include/uapi/sound/snd_ar_tokens.h
index 7ab8e11ca5c2..db62dc7f9c8a 100644
--- a/include/uapi/sound/snd_ar_tokens.h
+++ b/include/uapi/sound/snd_ar_tokens.h
@@ -57,6 +57,8 @@ enum ar_event_types {
  */
 #define SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX	256
 #define SND_SOC_AR_TPLG_VOL_CTL			257
+#define SND_SOC_AR_TPLG_SP_OP_MODE_CTL		258
+#define SND_SOC_AR_TPLG_SP_R0T0_CTL		259
 
 /*
  * %AR_TKN_U32_SUB_GRAPH_INSTANCE_ID:		Sub Graph Instance Id
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 5dd7f2c51d5c..c07a27bdd3a2 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1465,6 +1465,68 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+static int audioreach_get_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	ucontrol->value.enumerated.item[0] = audioreach_get_sp_operation_mode();
+
+	return 0;
+}
+
+/*
+ * "Speaker Protection Operation Mode" is read-only status.  Enter
+ * Calibration via the "Speaker Protection Calibrate" trigger instead,
+ * so a stale alsactl state file cannot flip the DSP into Calibration
+ * and nothing can leave the system stuck there.
+ */
+static int audioreach_put_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	return -EACCES;
+}
+
+/* One R0/T0 pair per speaker, written as a whole set */
+#define AR_SP_R0T0_CTL_COUNT	(MAX_SP_VI_SPEAKERS * 2)
+
+static int audioreach_info_sp_r0t0(struct snd_kcontrol *kcontrol,
+				   struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = AR_SP_R0T0_CTL_COUNT;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
+				  AR_SP_R0T0_CTL_COUNT);
+
+	return 0;
+}
+
+static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *scomp = snd_kcontrol_chip(kcontrol);
+	long cur[AR_SP_R0T0_CTL_COUNT];
+	int ret;
+
+	audioreach_get_sp_vi_r0t0(cur, AR_SP_R0T0_CTL_COUNT);
+	if (!memcmp(cur, ucontrol->value.integer.value, sizeof(cur)))
+		return 0;
+
+	ret = audioreach_set_sp_vi_r0t0(scomp->dev, ucontrol->value.integer.value,
+					AR_SP_R0T0_CTL_COUNT);
+	if (ret < 0)
+		return ret;
+
+	return 1;
+}
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
@@ -1505,6 +1567,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1524,6 +1587,14 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1550,6 +1621,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		audioreach_put_sp_op_mode, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

