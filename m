Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B3C606A333
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=IYfx0r3Q;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHW4+nKk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFqH1+jU
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 076A360386;
	Wed,  2 Dec 2026 11:45:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 076A360386
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208310;
	bh=VufeQ8ZPoAff0aW0RxEji1A/CmEdT4bgTRxco95zjeM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=IYfx0r3QcrRLB/TJKW19AM3B2lWoTBAyb0vDJj6m/MyaLIALK2vAV2HaN1zKneRHd
	 PMvo0qnDgu9GbypC/DEEfR/h8ZL+ibBw82KSL8xUURaReDwO830L+EifFWXNudjZrp
	 oTiHZs67h10Jajgv9XZVrFQ2tSCkrUHcI2uXANRc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5F745F89927; Wed,  2 Dec 2026 11:36:03 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5A51FF89923;
	Wed,  2 Dec 2026 11:36:03 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DAA8EF80557; Mon, 30 Nov 2026 22:23:24 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073802;
	b=T+VjPuhTE442NzCrCvXXiUJuXtW4rkV9PZ3ubS5QWvCMj80CEvbDGb5ZsxzGKBq7rSFp
	 YTwr/+HB44bRAPvurOdVDZalSpufpBJJLOcJ/+N91AqWnz43g4SoCXJUHSPZZoqqQNaId
	 gBb9/Lr4ZKTu4jW49pJpjK9fgNJzpk9zXs2AkCJ6TMVhHKew20LeKIosH1P/IzDokkFXg
	 PD86h4YnwO7zwtl+hUshPQQB31PXpnmUPnCQXFgCQE8T7OHNA3PrqR5Wctn9D7JZEyoDh
	 nU9xpNigEDUAYlOGz/MssCXVxj5FSKbtFXW3gC3opbIYI217tElccRS6VBNwK2pZwnw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073802;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=VufeQ8ZPoAff0aW0RxEji1A/CmEdT4bgTRxco95zjeM=;
	b=jkvMc0AU/GxdcPogO3Jyc6od4+WYq20M9jBEFJZTnGSri+HSec5wACe4yZFNWGuVkgPG
	 LKMJxNwOgmSgZXzfuuzLYvSBjz4mqTfuGJlwr5K9uDvIDmXmtzGDw087qjv+vzKjaFoO8
	 u37k4LpzVU2ey081tD942ZiChr7U7EF1AYUUdiaVXPAgz/dEjPZYy5xSGMXxG6tm3DyRm
	 ueyFM18Me9GxG4z9rCcqPdOiXOr1er6C5nosK3kvbE9cuvd98pqsJIXd3CkrdREiXSgvD
	 +S5823b5oww4+MTCfl9PWWQqYns4UwRbuzHpPaquoXbOlxebFjLRzZGf9rjqN3onpWw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=XHW4+nKk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=eFqH1+jU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A7B14F800D2
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A7B14F800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=XHW4+nKk;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=eFqH1+jU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQEJp2820238
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6BUjM7PFD4z
	SOFXwpxgmxutlJh+zRMdOmosnlcufcqA=; b=XHW4+nKkGQh8GZTQYI7PGxUs/Jo
	m938RhbiP1Q//W1PtdpzDe081ebgcj0R/wyYEr1/Y7fBDm4JnGuYawIlpmXbwDeu
	znoa1UIxYUqVR7DWvsiNFoO7bGHJfBPxQ4hN0VUouy1GpiHic8itmIbXr3Rk3kU5
	zZWWwbwO45YfaDsycqZMSRVivM2+cnHOGScoTNAlNTv7emxuyR1Gm2bWmDfkLX+d
	8NIHZHN3XLJTs4vPK5f0iY+VIUGVrXjgS5nq4/VZhlW/hcfXZSR/e0/VsMGNebtk
	tVhGHgaYuLkCGD51e7sgbRSSimG+nSH/5qVHbwN1ZriOwYBpKHH5uZDEDLA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dtpmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-949b0d322fcso171354285a.2
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073798; x=1796678598;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6BUjM7PFD4zSOFXwpxgmxutlJh+zRMdOmosnlcufcqA=;
        b=eFqH1+jU3ts937wWrrMq0Y2zOp2wedfRCeTNoWx0iWd2X2R5GmCNf1HrEEBBxGanDp
         AjXohm7N67DYpbQcnSpyya4iv+RlE7pU/688YlzebiIP7jivuuuaz+WD4ZJnT6DJJsGt
         X397KPXFoFBV7Qve66TWsJmaINvtpwEYwAu7byGtekCsGy+e+C+VtQjNKEmjV/NOJibm
         xDiihF+JMzX/2TOQHQtHkFqZm0uGLuBVPK4K4vdKFXzIgr2NM7/LqbT/0aqIzQ2a3nE5
         3PtWA1R7fXKFxXk4poJVxqP3h/vzjLH6AHHaHF0gR1rdduiz8kTTzgAK8KHAiKvnO10D
         UsHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073798; x=1796678598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6BUjM7PFD4zSOFXwpxgmxutlJh+zRMdOmosnlcufcqA=;
        b=F2TAtVmu8uqtMYnv3Vm1Gj31zrmxX5QCD8+z53sOWTLjIB1uyge9HskH9hjBoOAR7K
         2DubYr1TgQJDR/C8pUXDXLMJgY4aefCl2cIWvO7y6S33gboO3VDxRXnID80PuYQBn/9a
         8uASoh7+4lReI9s0dUlVtr3PB2FFLos9r8b/nV+y+tu8uCnspmlvCmC3keq43OA/s/vS
         VsH+Nid2+e2IT3OCu4KlOvzGdBRQbvkSo/N1ucMOLFLgSwBlngB2egx0kK9ASaAXQ4Ge
         XFlgg4voXZLNZLBYIckpknSlc+ZYYoVBt5Anlq7rWAmhGhfpghQrPaCZztN7myQDT0rm
         7RJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFykLBcOf3xLOZJ9cIj+kqcTRJ3D9xRDBmHsOZPmEFMwvRPmph6MZgpElyU31YDlsqgcugrmnoQYfyo@alsa-project.org
X-Gm-Message-State: APuU4Z/HKy4cUj7I1CjoSKupw4AF7znLaBdHz1HjoXk9Koh/Y8GJye79
	DsBIRsnfASb/vuQnlbnV2TrPij5JHMYwwXf1O5mhCr8AhEfga3yKiJXoi6aWjTot7Trgz9dXL/c
	eMNvq8AI6z4sJNXcAQs6pCVZ+9dMYOaQNfZi7lVBhCr18EHqKqGNImHmnqkuA77qdJQ==
X-Gm-Gg: AZFdTZdPk4buLrwBy3qRIJxqbRUVquXjgNNEjoogf7wszPHGig/xOt61JaE0RqocZKu
	up3fsvuJIcbnVZcz5bhxzmJKgl63lKjhqTVWpWxroB5mdjUKtMxXvJYITIsKlJ/yJbTReogNBHI
	znDX0Rr6wr5H1X34gEdxvlC0TMhqffHheidNVO3Q2xGYEu/dz3DJ30y20n8PL1V3Rze7o3F5Do6
	XrrS9/3lyxqDLCGXQFJt6Q1WQt/g5+14WtL4TNuRmxv56iTAjCvRuWZtu+CzriRG948zN7U36+e
	cDYXFv9PGzTT4KXnt9pxsH1AXFc4HmcOmh1MjXYA4laQULauveAxM2LbvXpW34J566WvaDO1Rjd
	uP13cl15UZDo4dLVj79ZLB3NPyctZT1ylxOX/NKlv8+zD0Exn41baR6wQikHfaOHl
X-Received: by 2002:a05:620a:2b8a:b0:947:b201:faba with SMTP id
 af79cd13be357-949bab0eea6mr6215050385a.66.1796073797559;
        Mon, 30 Nov 2026 13:23:17 -0800 (PST)
X-Received: by 2002:a05:620a:2b8a:b0:947:b201:faba with SMTP id
 af79cd13be357-949bab0eea6mr6215044885a.66.1796073796864;
        Mon, 30 Nov 2026 13:23:16 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:16 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 04/24] ASoC: qcom: sdw: add per-direction stream runtimes
 for multi_direction links
Date: Mon, 30 Nov 2026 21:22:38 +0000
Message-ID: <20261130212258.7376-5-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: jXMPqgkQwgHFq6dJA41iUxbUVkB1Kdr3
X-Proofpoint-GUID: jXMPqgkQwgHFq6dJA41iUxbUVkB1Kdr3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX57t7bv0mVF3O
 HXpBPM0O7f+jPS6Xmpnd8DXiCg09FS33L2dPFuQCwLbcIQxij5iDHupjPVf3CG4fWD8DL2R8Ir4
 n1FYu97bKeuFm/Ni7QdBmV8KzoxS9bzNyfQB9tTC/vEmNSwhI2+BmUPp/n6a0HBwYRXfTg0tjgb
 Drio/VCCnTkqr8hN3SHfq0NT/WuAqTdmPj34SvsBEydHv273ELpAVJm3mvTdHIWjOk/nqhfgBxa
 y73SVcufG8cFqaF3w3kyZV+CH+cQ57j4fzn/C8QpRrISYOcL3IG0aY/Ny7USxuGOTN8wpTCGUpB
 RHhkqWB0jpqHmaprocXXB64nRT/I6IbdFdOGTEwhc9jaqQ6yVWwvSSZTpczZRm7yIXEJuJTeacT
 I+jhNxGiU/+WHx+gQhfpf5kPALY3fdHMWi2Jq2AlR5PWPx2kcxxCyeMr7+qo9+uUeUhi7YpmyDh
 Bc8IqgXSVgsjLLJaRYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzQzmCITcFQ8v
 A6jiZCkpe7HRvAfiY1QFE8UZHcPtXQ7hWEf1ecHv4P7IV4f9065yaZZrq2cTn6fCCMp76BxA931
 q3sIlzmX7EGI/Pq2wnT6TYvoMkVM3ZA=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0de946 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Npvw59_4gY62FyUIyv0A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: HBSHZA27QM2HGOG53VSPXFVCDYLVO6LI
X-Message-ID-Hash: HBSHZA27QM2HGOG53VSPXFVCDYLVO6LI
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:49 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/HBSHZA27QM2HGOG53VSPXFVCDYLVO6LI/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

A SoundWire BE link with multi_direction_codecs carries codec DAIs of
both directions, and each direction needs its own sdw_stream_runtime.

Split startup, prepare, hw_free and shutdown into per-direction helpers
and run them for both directions on such links. Stream runtime names
are suffixed with "-Playback" / "-Capture" to keep debug output
unambiguous. A small sdw_find_dir_stream() helper centralises the
"find the stream for this direction" lookup that was previously
open-coded in each callback.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/sdw.c | 232 +++++++++++++++++++++++++++++++++----------
 1 file changed, 178 insertions(+), 54 deletions(-)

diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index 6576b47a4c8c..82f1c47a788c 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -5,9 +5,55 @@
 #include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include "sdw.h"
 
+static struct sdw_stream_runtime *
+qcom_snd_sdw_alloc_stream(const char *cpu_name, int dir)
+{
+	const char *suffix = (dir == SNDRV_PCM_STREAM_PLAYBACK) ?
+			     "Playback" : "Capture";
+	struct sdw_stream_runtime *sr;
+	char *name;
+
+	name = kasprintf(GFP_KERNEL, "%s-%s", cpu_name, suffix);
+	if (!name)
+		return NULL;
+
+	sr = sdw_alloc_stream(name, SDW_STREAM_PCM);
+	if (!sr) {
+		kfree(name);
+		return NULL;
+	}
+	return sr;
+}
+
+static void qcom_snd_sdw_release_stream(struct sdw_stream_runtime *sr)
+{
+	if (!sr)
+		return;
+	kfree(sr->name);
+	sdw_release_stream(sr);
+}
+
+static struct sdw_stream_runtime *
+sdw_find_dir_stream(struct snd_soc_pcm_runtime *rtd, int dir)
+{
+	struct snd_soc_dai *codec_dai;
+	struct sdw_stream_runtime *sr;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		if (!snd_soc_dai_stream_valid(codec_dai, dir))
+			continue;
+		sr = snd_soc_dai_get_stream(codec_dai, dir);
+		if (!IS_ERR(sr) && sr)
+			return sr;
+	}
+	return NULL;
+}
+
 static bool qcom_snd_is_sdw_dai(int id)
 {
 	switch (id) {
@@ -49,43 +95,42 @@ static bool qcom_snd_is_sdw_dai(int id)
 	return false;
 }
 
-/**
- * qcom_snd_sdw_startup() - Helper to start Soundwire stream for SoC audio card
- * @substream: The PCM substream from audio, as passed to snd_soc_ops->startup()
- *
- * Helper for the SoC audio card (snd_soc_ops->startup()) to allocate and set
- * Soundwire stream runtime to each codec DAI.
- *
- * The shutdown() callback should call sdw_release_stream() on the same
- * sdw_stream_runtime.
- *
- * Return: 0 or errno
+/*
+ * Allocate a stream runtime for one direction and set it on the codec DAIs
+ * of that direction.
  */
-int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
+static int qcom_snd_sdw_setup_dir(struct snd_soc_pcm_runtime *rtd, int dir)
 {
-	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	u32 rx_ch[SDW_MAX_PORTS], tx_ch[SDW_MAX_PORTS];
+	const char *cpu_name = snd_soc_rtd_to_cpu(rtd, 0)->name;
 	struct sdw_stream_runtime *sruntime;
 	struct snd_soc_dai *codec_dai;
+	u32 rx_ch[SDW_MAX_PORTS], tx_ch[SDW_MAX_PORTS];
 	u32 rx_ch_cnt = 0, tx_ch_cnt = 0;
 	int ret, i, j;
+	bool used = false;
 
-	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		if (snd_soc_dai_stream_valid(codec_dai, dir)) {
+			used = true;
+			break;
+		}
+	}
+	if (!used)
 		return 0;
 
-	sruntime = sdw_alloc_stream(cpu_dai->name, SDW_STREAM_PCM);
+	sruntime = qcom_snd_sdw_alloc_stream(cpu_name, dir);
 	if (!sruntime)
 		return -ENOMEM;
 
 	for_each_rtd_codec_dais(rtd, i, codec_dai) {
-		ret = snd_soc_dai_set_stream(codec_dai, sruntime,
-					     substream->stream);
+		if (!snd_soc_dai_stream_valid(codec_dai, dir))
+			continue;
+
+		ret = snd_soc_dai_set_stream(codec_dai, sruntime, dir);
 		if (ret < 0 && ret != -ENOTSUPP) {
 			dev_err(rtd->dev, "Failed to set sdw stream on %s\n", codec_dai->name);
-			goto err_set_stream;
+			goto err;
 		} else if (ret == -ENOTSUPP) {
-			/* Ignore unsupported */
 			continue;
 		}
 
@@ -93,59 +138,106 @@ int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 						  &rx_ch_cnt, rx_ch);
 		if (ret != 0 && ret != -ENOTSUPP) {
 			dev_err(rtd->dev, "Failed to get codec chan map %s\n", codec_dai->name);
-			goto err_set_stream;
-		} else if (ret == -ENOTSUPP) {
-			/* Ignore unsupported */
-			continue;
+			goto err;
 		}
 	}
 
-	switch (cpu_dai->id) {
+	switch (snd_soc_rtd_to_cpu(rtd, 0)->id) {
 	case RX_CODEC_DMA_RX_0:
 	case TX_CODEC_DMA_TX_3:
 		if (tx_ch_cnt || rx_ch_cnt) {
 			for_each_rtd_codec_dais(rtd, j, codec_dai) {
+				if (!snd_soc_dai_stream_valid(codec_dai, dir))
+					continue;
 				ret = snd_soc_dai_set_channel_map(codec_dai,
 								  tx_ch_cnt, tx_ch,
 								  rx_ch_cnt, rx_ch);
 				if (ret != 0 && ret != -ENOTSUPP)
-					goto err_set_stream;
+					goto err;
 			}
 		}
 	}
 
 	return 0;
-
-err_set_stream:
-	sdw_release_stream(sruntime);
-
+err:
+	qcom_snd_sdw_release_stream(sruntime);
 	return ret;
 }
-EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
 
-int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
-			 bool *stream_prepared)
+/**
+ * qcom_snd_sdw_startup() - Helper to start Soundwire stream for SoC audio card
+ * @substream: The PCM substream from audio, as passed to snd_soc_ops->startup()
+ *
+ * Helper for the SoC audio card (snd_soc_ops->startup()) to allocate and set
+ * Soundwire stream runtime to each codec DAI.
+ *
+ * The shutdown() callback should call sdw_release_stream() on the same
+ * sdw_stream_runtime.
+ *
+ * Return: 0 or errno
+ */
+int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	struct sdw_stream_runtime *sruntime;
 	int ret;
 
-
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
 		return 0;
 
-	sruntime = qcom_snd_sdw_get_stream(substream);
-	if (!sruntime)
-		return 0;
+	ret = qcom_snd_sdw_setup_dir(rtd, substream->stream);
+	if (ret)
+		return ret;
 
-	if (*stream_prepared)
+	/* Also set up the stream of the other direction on such links */
+	if (rtd->dai_link->multi_direction_codecs) {
+		ret = qcom_snd_sdw_setup_dir(rtd, substream->stream ^ 1);
+		if (ret) {
+			qcom_snd_sdw_release_stream(
+				sdw_find_dir_stream(rtd, substream->stream));
+			return ret;
+		}
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
+
+/* Prepare+enable the SDW stream for one direction. */
+static int qcom_snd_sdw_prepare_dir(struct snd_soc_pcm_runtime *rtd, int dir)
+{
+	struct sdw_stream_runtime *sruntime;
+	int ret;
+
+	sruntime = sdw_find_dir_stream(rtd, dir);
+	if (!sruntime)
 		return 0;
 
 	ret = sdw_prepare_stream(sruntime);
 	if (ret)
 		return ret;
 
+	ret = sdw_enable_stream(sruntime);
+	if (ret) {
+		sdw_deprepare_stream(sruntime);
+		return ret;
+	}
+	return 0;
+}
+
+int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
+			 bool *stream_prepared)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	int ret;
+
+	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
+		return 0;
+
+	if (*stream_prepared)
+		return 0;
+
 	/**
 	 * NOTE: there is a strict hw requirement about the ordering of port
 	 * enables and actual WSA881x PA enable. PA enable should only happen
@@ -153,15 +245,32 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 	 * accumulated resulting in Click/Pop Noise
 	 * PA enable/mute are handled as part of codec DAPM and digital mute.
 	 */
-
-	ret = sdw_enable_stream(sruntime);
-	if (ret) {
-		sdw_deprepare_stream(sruntime);
+	ret = qcom_snd_sdw_prepare_dir(rtd, substream->stream);
+	if (ret)
 		return ret;
+
+	if (rtd->dai_link->multi_direction_codecs) {
+		struct sdw_stream_runtime *sr_opp =
+			sdw_find_dir_stream(rtd, substream->stream ^ 1);
+
+		/* Skip if no slave registered at hw_params (e.g. VI off) */
+		if (sr_opp && sr_opp->state != SDW_STREAM_ALLOCATED) {
+			ret = qcom_snd_sdw_prepare_dir(rtd,
+						       substream->stream ^ 1);
+			if (ret) {
+				struct sdw_stream_runtime *sr =
+					sdw_find_dir_stream(rtd, substream->stream);
+				if (sr) {
+					sdw_disable_stream(sr);
+					sdw_deprepare_stream(sr);
+				}
+				return ret;
+			}
+		}
 	}
-	*stream_prepared  = true;
 
-	return ret;
+	*stream_prepared = true;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_prepare);
 
@@ -187,9 +296,13 @@ EXPORT_SYMBOL_GPL(qcom_snd_sdw_get_stream);
 
 void qcom_snd_sdw_shutdown(struct snd_pcm_substream *substream)
 {
-	struct sdw_stream_runtime *sruntime = qcom_snd_sdw_get_stream(substream);
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+
+	qcom_snd_sdw_release_stream(sdw_find_dir_stream(rtd, substream->stream));
 
-	sdw_release_stream(sruntime);
+	if (rtd->dai_link->multi_direction_codecs)
+		qcom_snd_sdw_release_stream(
+			sdw_find_dir_stream(rtd, substream->stream ^ 1));
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_shutdown);
 
@@ -197,18 +310,29 @@ int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepa
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *sr;
 
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
 		return 0;
 
-	sruntime = qcom_snd_sdw_get_stream(substream);
-	if (sruntime && *stream_prepared) {
-		sdw_disable_stream(sruntime);
-		sdw_deprepare_stream(sruntime);
-		*stream_prepared = false;
+	if (!*stream_prepared)
+		return 0;
+
+	sr = sdw_find_dir_stream(rtd, substream->stream);
+	if (sr) {
+		sdw_disable_stream(sr);
+		sdw_deprepare_stream(sr);
+	}
+
+	if (rtd->dai_link->multi_direction_codecs) {
+		sr = sdw_find_dir_stream(rtd, substream->stream ^ 1);
+		if (sr && sr->state != SDW_STREAM_ALLOCATED) {
+			sdw_disable_stream(sr);
+			sdw_deprepare_stream(sr);
+		}
 	}
 
+	*stream_prepared = false;
 	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_hw_free);
-- 
2.53.0

