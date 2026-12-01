Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96930606A323
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=uGO1wiXw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ni0TCTCE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGlBgxt0
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 15133606EC;
	Wed,  2 Dec 2026 11:58:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 15133606EC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209146;
	bh=LD0gP0m6/qBc5yn0Lg3DQzi3nsL2t/g/c3EOKyoS06M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=uGO1wiXwyPqIDwhc1mNPFEHvcq+UQ2K/7Aq8v0nk/pYsh05EXYq75fzD88u/LdB1+
	 0EWrkzE2ScszUDrfSm4bmaJoSafmUQuLBxMw5VKgZKxktHNZTAsH0JZBsozaTAxXaE
	 BE/bhZ5dq8V8F/C7k/9pQQHz40pB8ZWf1DwDHouE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EEBCFF89DAB; Wed,  2 Dec 2026 11:40:26 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2C30AF89DAD;
	Wed,  2 Dec 2026 11:40:26 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AC042F8053D; Tue,  1 Dec 2026 13:48:44 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129312;
	b=q+ZqEAQF+bJ4yJMWcPPSPo6lG6wr4kZAr8oDlNuTpOSfFBflaipwlPQra/8HgMdYiOYM
	 FjaMKN+1oWjaLwPAjwCsywUvj+EMzG0891dJgK6I7QI9SsLufDWVfjcBHsxienP2HgByS
	 t116ykCZzRLF4nLOB7dFgP9D8Vx30IlC1/r4lCnzgBQf2fzbuYCkXp9G2oa9PK4pGb/GA
	 eoOdb/95kAH7We/6mAZJzlkYnMcvjw9rXBhclfOHQvE07UY0mD5HpeDHYyIZmuEiDey2g
	 UPUGTBnAfHOBzUAMWgZhGD29WeHwFTsNqxP+tiy9LIDXwvENMdiZU5Pj1EHpgJxaEQQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129312;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=LD0gP0m6/qBc5yn0Lg3DQzi3nsL2t/g/c3EOKyoS06M=;
	b=OHfySEigmb3ra3/07sA/qedaqjiZ1iTF0PV1ONt2wSaVOiv4dNadkqvHMzfYWGA8hgn/
	 DTsW32ysoBV58bQ97QAn78J/wiKyWKmJMR06UH1XR26qUGAi6gEI9chVaH6gLJUEH2Pe0
	 LzDkToUNlajb5pqhAlNRbXX7j12vsd8VjpoQhfDr90WdFe2X27ddV/2fvQ/27fJMQXqLZ
	 Wr6SN4WF5KHg07MtCCsyAOE7ME7Ipyaoml/QgGglMOe6gKYJpHIBiT23I/vQ+JIeg8F9z
	 ZJs74441R+dGx+n4HWhkv1WmvDUhAcEjIvAkc+lE6q6jOcOXWqqXRUopomNizmsQLEA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=ni0TCTCE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=OGlBgxt0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 917ABF8053D
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 917ABF8053D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=ni0TCTCE;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=OGlBgxt0
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQ7oI1722618
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=nXWOzspNYQo
	o/LR20w0iIIS9MVcuy6igeaD6oR/5JDc=; b=ni0TCTCE6ngW3tdCQh3PrMTM5Ja
	FjUOZtGNx262JLHvW/6s+VUIV4H2L0rE3y9nOwaSnHBgecXPkTI9DKtMeA0h5CPH
	I+ZNw7L2rndpfVK3VYJL2lemGeZC09W0OzCbbEVlbsReHC1TaYore2RzjDzTKMpW
	WiY7fe8miLjprjIuSu4C4suSEybDBKqN2U+fJ1Cy0PEnfWeNSSOLEiF26b5Uh32i
	fg7uIEVDDcvK3Ch1TD29TyXHeDcRCpAw+DYgvVvyudoRc8k9rsML9jLM/Gg+pFwd
	ZQca+q3LmvqYffNhkm4FJXNjLfeeUqOK/JZx9Di2vEMq5b9b5CC5KWyMcHQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfqg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-944138ed63fso1225080285a.3
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129307; x=1796734107;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nXWOzspNYQoo/LR20w0iIIS9MVcuy6igeaD6oR/5JDc=;
        b=OGlBgxt0MlGGa0OaGdMd5F10OQJpTC/g/mYc+ltmAjx3UbVyZnZKMwiEHhn/PcPnPR
         Oz1AGs9gcqTJSngBQLXqTHiYaJZz4nO5as7Nm1tYdAAKnB0yFq+ujPRy3FlI+sAd9Dky
         7L6Zv4P3kZY1aNb3PFQxc/Q/SaEYmERL+we2eTa0Fq54p3Bx3VAU8MHGxnZnt9OZIp6B
         xIpfPbBiNpjK+nAj4zYFSKUoSUjr/suZ79HVwv66NFhpn1sahAyPW5K5AQh9K2p7fqkk
         doqvtro7LN/oMIfTiTf2u4vmRoj16da9l2Ftvflp34LhmFe1mIOEuhSWO0i7cR8btoVE
         V8IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129307; x=1796734107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nXWOzspNYQoo/LR20w0iIIS9MVcuy6igeaD6oR/5JDc=;
        b=0IF6INN6KtOgo3PihYCUth0T9iZ1p2EZGHPSLN0RtouK2vLOA+Y0yB/kXp6X5M65ze
         kORJR4Bk7c0jO1W+onYSUY0lcktr9wKALtkOW8mTfW71qJPB4HAkmC69JFMBG+lvufqX
         w3UEHOERwGvAPM6N77NogNV0F/qlxNCuOovgaaUkSDIvqoDChsAprRP1CFzzht+oEr09
         +SgPtS7ig7IbrX19Qg1mMwEVkfNWB+5yjLXeD3qbiRVVFfDR7Bm0TY7LwWxrRFvwY+r6
         US5p1ujjqVqO6Rf6Xc5IcrK+wiGRfO2BZ6J3TkidWgX7suiHgVthNgHj4SnmBbnpZ9hX
         xQYw==
X-Forwarded-Encrypted: i=1;
 AL+hErEMm+e8cQnwuYN6J6J2a1pmoQcuIUQeJSARXARUT8YNFk2w+Lo4hLeUCJEm3eXRhLZRD+R6vVq3Gd/j@alsa-project.org
X-Gm-Message-State: APuU4Z/PuNqxperPFdhaFgWb7xDBvfaVL2YfSa3To0bW9Bgm8xOY+zq9
	16nNV6kt3tyIYTARuX6eFL3PAV2X4xBD+isUbkHUJJvSs3tTbSp7CcoZ/+NBAWwd0QPkegenPZV
	rOztJmvN4i1ZGDApibY57jCSmG5M/2S6NlQbaolW8w3JigjubQsaInzmTJ0kayjfluw==
X-Gm-Gg: AZFdTZfphRzbPzexSq9k6Z2oFRhcbWzxEeW+tBhZGI3U3QQWHfWlQE0TonM0EquTzHR
	OiSq4g48jXP/4FTAlomwWgUF7YiR9NlY/VXtLapDIYckpByoKENRjGTpmX+N/OJybLsBJFxtp+Y
	GXwJKA2Ty8QBOgzYG5383Nl2i62mJKMjEAfhlvWXeceXkX3j7g0RgzMpaCo6AbEXb+H7nJJ08Eo
	m6IO+z5mmhfNwUWQFJyg+9+0eOhut8Ofa1nWq2BVYcUaIb0hh0Jd/xykYOHwY6YC49QFN/W85d1
	13zR4g2tNqNytsgAE6KXNYuo9Q9SrUIllDLO0P19PVZ9jcIKZHKUyGO1szv/+rycbRKCAiTrMNZ
	7vNdcLbQuDDqqbJDjnNnKRnTcTdh2aUbehHczyXe1KlWiHONKri15Ry8A8Gb3GEEW
X-Received: by 2002:a05:620a:170d:b0:949:67ff:56c9 with SMTP id
 af79cd13be357-949bab4e414mr6580497985a.70.1796129307453;
        Tue, 01 Dec 2026 04:48:27 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:949:67ff:56c9 with SMTP id
 af79cd13be357-949bab4e414mr6580491985a.70.1796129306891;
        Tue, 01 Dec 2026 04:48:26 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:26 -0800 (PST)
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
 Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 14/24] ASoC: qcom: audioreach: send cached R0/T0 to the VI
 module in normal mode
Date: Tue,  1 Dec 2026 12:47:43 +0000
Message-ID: <20261201124753.196748-15-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: S42HErAleQO0kpFTpeBiy2AzJgUOVdN9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzDuu7fC3eaj9
 FyYzQhUqY0qcoBQ7/GomSdqKoG3V+GEdWICJajiYdDO3wHsNXRI8tXHw4eYbZfnWd8lOiQf+RSD
 85smS5chxLn6p0u5bFN10qfpeuWMNqVKK7M3OuV7gJfKlbaeaLs2Ep6KG+IOTJcVC4D3jRVAQEP
 q9n0tus1NpJ9YtxttFTF+lAcqvxYvROOpzUJzbe6oLsaCZlwtxmaxiDX5n/DL2yCpbWua5XspFB
 X8+n8Wha7I+6l6l5s1EJIQDSPshwisHcbQb4vr6d69sNHhD61l5brX/93+1ss/PFRqsmw1d0N46
 ZX0ijDk6pwqdr2W+KAy8FcY0uIwP4KxeAX/kl9allXb9LMj5qaIKG/gYpiaDSecXhDD0ioNf78Z
 MWh8+19j4ksZHaM3ZgUN23G8Pn0Zbd3YKOdzCKCFA9QcHyKcc1wOsPQEVneVUJNj0BQqZdYEPPx
 +yCLyR6ubkQ0+QfJa/g==
X-Proofpoint-ORIG-GUID: S42HErAleQO0kpFTpeBiy2AzJgUOVdN9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX0JN7du/GwDGe
 ElEreR+YiT9Ufiln0+f1oIw+oC6AHq5iNMsOtlcfFOxdrTcmTmGHJSFJduLyG5Be2FB89XHLDZg
 iNwODygEvSGP3qYKiRnw9eUadBzBUZ8=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec21c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=AMPNuP1iUC2PUEDpgJ8A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: VPVVXGDMYY2E233MZPXFWJ5GMHRMYSV2
X-Message-ID-Hash: VPVVXGDMYY2E233MZPXFWJ5GMHRMYSV2
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:23 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VPVVXGDMYY2E233MZPXFWJ5GMHRMYSV2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

In normal mode the VI module needs each speaker's calibrated resistance
and temperature, otherwise thermal protection has no reference.

Send the stored values with PARAM_ID_SP_TH_VI_R0T0_CFG in normal mode
and store the result of each successful calibration. Values written
from userspace are range checked, and a graph whose speaker count does
not match the stored set is refused instead of being partly configured.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 170 ++++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  21 ++++
 2 files changed, 191 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index dd0b70013a0e..19e00563c783 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -35,6 +35,15 @@ struct sp_vi_r0_result {
 static struct sp_vi_r0_result sp_vi_r0;
 static DEFINE_MUTEX(sp_vi_r0_lock);
 
+struct sp_vi_r0t0_cfg {
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	s16 t0_cali_q6[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
+static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -285,6 +294,15 @@ struct apm_module_sp_vi_channel_map_cfg {
 				sizeof(struct apm_module_sp_vi_channel_map_cfg) + \
 				(ch) * sizeof(uint32_t), 8)
 
+struct apm_module_sp_th_vi_r0t0_cfg {
+	struct apm_module_param_data param_data;
+	struct param_id_sp_th_vi_r0t0_cfg cfg;
+} __packed;
+
+#define APM_SP_TH_VI_R0T0_CFG_PSIZE(ch) ALIGN( \
+				sizeof(struct apm_module_sp_th_vi_r0t0_cfg) + \
+				(ch) * sizeof(struct vi_r0t0_cfg), 8)
+
 static void *__audioreach_alloc_pkt(int payload_size, uint32_t opcode, uint32_t token,
 				    uint32_t src_port, uint32_t dest_port, bool has_cmd_hdr)
 {
@@ -1542,6 +1560,86 @@ static int sp_vi_q24_to_int_frac(s32 val, int *frac)
 	return val >> 24;
 }
 
+#define SP_VI_R0_MIN_Q24	(1 << 22)		/* 0.25 ohm */
+#define SP_VI_R0_MAX_Q24	(64 << 24)		/* 64 ohms */
+
+#define SP_VI_T0_MIN_Q6		(-30 * 64)
+#define SP_VI_T0_MAX_Q6		(80 * 64)
+
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	memset(vals, 0, count * sizeof(*vals));
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+	for (i = 0; i < sp_vi_r0t0_cfg.num_ch && 2 * i + 1 < count; i++) {
+		vals[2 * i] = sp_vi_r0t0_cfg.r0_cali_q24[i];
+		vals[2 * i + 1] = sp_vi_r0t0_cfg.t0_cali_q6[i];
+	}
+}
+
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
+{
+	struct sp_vi_r0t0_cfg new = {};
+	unsigned int i, num_ch;
+
+	/* One R0 and one T0 per channel, so an odd count cannot be complete. */
+	if (!count || count % 2)
+		return -EINVAL;
+
+	num_ch = min(count / 2, (unsigned int)MAX_SP_VI_SPEAKERS);
+
+	/* A trailing all-zero pair is padding, as zero is not a plausible R0 */
+	while (num_ch && !vals[2 * (num_ch - 1)] && !vals[2 * (num_ch - 1) + 1])
+		num_ch--;
+
+	if (!num_ch) {
+		dev_err(dev, "SP R0T0 has no channels set\n");
+		return -EINVAL;
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		long r0 = vals[2 * i];
+		long t0 = vals[2 * i + 1];
+		int r0_int, r0_frac;
+
+		if (r0 < SP_VI_R0_MIN_Q24 || r0 > SP_VI_R0_MAX_Q24) {
+			r0_int = sp_vi_q24_to_int_frac(r0, &r0_frac);
+			dev_err(dev, "Channel %u R0 %d.%03d ohms (Q24 %ld) out of range\n",
+				i, r0_int, r0_frac, r0);
+			return -ERANGE;
+		}
+
+		if (t0 < SP_VI_T0_MIN_Q6 || t0 > SP_VI_T0_MAX_Q6) {
+			dev_err(dev, "Channel %u T0 %ld.%03ld degC (Q6 %ld) out of range\n",
+				i, t0 / 64, abs((t0 % 64) * 1000 / 64), t0);
+			return -ERANGE;
+		}
+
+		new.r0_cali_q24[i] = r0;
+		new.t0_cali_q6[i] = t0;
+	}
+	new.num_ch = num_ch;
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+
+	sp_vi_r0t0_cfg = new;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		r0_int = sp_vi_q24_to_int_frac(new.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "SP channel %u: R0 %d.%03d ohms (Q24 %d), T0 %d.%03d degC (Q6 %d)\n",
+			 i, r0_int, r0_frac, new.r0_cali_q24[i],
+			 new.t0_cali_q6[i] / 64,
+			 abs((new.t0_cali_q6[i] % 64) * 1000 / 64),
+			 new.t0_cali_q6[i]);
+	}
+
+	return num_ch;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
@@ -1606,6 +1704,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 	}
 
+	/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+	if (success) {
+		guard(mutex)(&sp_vi_r0t0_cfg_lock);
+		sp_vi_r0t0_cfg.num_ch = num_ch;
+		for (i = 0; i < num_ch; i++)
+			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+	}
+
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 
 	/* Edge-triggered: the mode auto-returns to Normal on terminal state. */
@@ -1750,6 +1856,70 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	kfree(pkt);
 
+	if (rc)
+		return rc;
+
+	if (sp_operation_mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
+		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
+		int r0t0_sz;
+
+		guard(mutex)(&sp_vi_r0t0_cfg_lock);
+
+		if (!sp_vi_r0t0_cfg.num_ch)
+			return 0;
+
+		if (sp_vi_r0t0_cfg.num_ch != num_speakers) {
+			dev_err(graph->dev,
+				"SP R0T0 is for %u speakers, graph has %u\n",
+				sp_vi_r0t0_cfg.num_ch, num_speakers);
+			return -EINVAL;
+		}
+
+		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(sp_vi_r0t0_cfg.num_ch);
+		pkt = audioreach_alloc_apm_cmd_pkt(r0t0_sz, APM_CMD_SET_CFG, 0);
+		if (IS_ERR(pkt))
+			return PTR_ERR(pkt);
+
+		p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+
+		r0t0_cfg = p;
+		param_data = &r0t0_cfg->param_data;
+		param_data->module_instance_id = module->instance_id;
+		param_data->error_code = 0;
+		param_data->param_id = PARAM_ID_SP_TH_VI_R0T0_CFG;
+		param_data->param_size = r0t0_sz - APM_MODULE_PARAM_DATA_SIZE;
+
+		r0t0_cfg->cfg.num_ch = sp_vi_r0t0_cfg.num_ch;
+		for (i = 0; i < sp_vi_r0t0_cfg.num_ch; i++) {
+			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = sp_vi_r0t0_cfg.r0_cali_q24[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = sp_vi_r0t0_cfg.t0_cali_q6[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].reserved = 0;
+		}
+
+		rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+
+		kfree(pkt);
+
+		if (rc) {
+			dev_err(graph->dev, "SP activation failed: %d\n", rc);
+			return rc;
+		}
+
+		/* Protection is now active on the DSP */
+		dev_info(graph->dev, "SP active in Normal mode (%u channels)\n",
+			 sp_vi_r0t0_cfg.num_ch);
+		for (i = 0; i < sp_vi_r0t0_cfg.num_ch; i++) {
+			int r0_int, r0_frac;
+
+			r0_int = sp_vi_q24_to_int_frac(sp_vi_r0t0_cfg.r0_cali_q24[i], &r0_frac);
+			dev_info(graph->dev,
+				 "  SP ch%u: R0 %d.%03d ohms, T0 %d.%03d degC\n",
+				 i, r0_int, r0_frac,
+				 sp_vi_r0t0_cfg.t0_cali_q6[i] / 64,
+				 abs((sp_vi_r0t0_cfg.t0_cali_q6[i] % 64) * 1000 / 64));
+		}
+	}
+
 	return rc;
 }
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index bb632d3ca0a7..1a79d51e4ea0 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -723,6 +723,25 @@ struct param_id_sp_vi_channel_map_cfg {
 	uint32_t channel_mapping[];
 } __packed;
 
+#define PARAM_ID_SP_TH_VI_R0T0_CFG		0x080011f5
+
+/**
+ * struct vi_r0t0_cfg - Per-speaker calibrated R0/T0
+ * @r0_cali_q24: Calibrated DC resistance in ohms, Q24.
+ * @t0_cali_q6: Calibrated temperature in degrees C, Q6.
+ * @reserved: Padding, must be zero.
+ */
+struct vi_r0t0_cfg {
+	int32_t r0_cali_q24;
+	int16_t t0_cali_q6;
+	int16_t reserved;
+} __packed;
+
+struct param_id_sp_th_vi_r0t0_cfg {
+	uint32_t num_ch;
+	struct vi_r0t0_cfg r0t0_cfg[];
+} __packed;
+
 /* VI per-speaker calibration event, raised every frame in calibration mode */
 #define EVENT_ID_VI_PER_SPKR_CALIBRATION	0x08001511
 
@@ -1115,6 +1134,8 @@ int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      uint32_t param_id, uint32_t param_val);
 u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
-- 
2.53.0

