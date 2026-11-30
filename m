Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EB0606A33A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=bMsPFbnC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGx1sDTr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cg3sDp9+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 157106048D;
	Wed,  2 Dec 2026 11:47:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 157106048D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208476;
	bh=hxln985AwQqRc3rSHgLTVvKDVvDFF9SZSdKEDxFWxFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=bMsPFbnCX3k/4gg1xALEnsmHw94CNB7wpV5cjyxpr4bfRBJ8TyTHiTlRb2h61HSIR
	 +uotODZwlYRNm/tpOdMhp9tIP/7xRZ50D2QiyTOTIw6gpWq0Bf0ugoCsvdDd8Mx47W
	 vcyvy7B6Mz+Z4lN8+eGa4W9wjNAaVDE5nhChq9JQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1920EF899E1; Wed,  2 Dec 2026 11:37:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1243BF899E1;
	Wed,  2 Dec 2026 11:37:19 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 42B9FF80557; Mon, 30 Nov 2026 22:23:43 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073821;
	b=c29+5YF7DMBWQBdN5denPF32yHi6asECpzJpspKrO6XvSTpO2XIW6pIMKAxvVHxrj1be
	 isptjU71bQAJTpQtU7/69xO/bfnWD6OdJv0/7B7F7nanShhKZVTFHD+5kcSORdNIhc+6W
	 XyOXVrndF3aWcwFtV8CxWg6mW4spy5ifsC9TJ5EYi2oWXtEW/QjNjrDy3uI7NLJnBRedh
	 R5/ASfCoByuU04x8psI97jArFYMKSD0jMt8yisouE6T1N1nQS4ks4noH9LhEjPViUZZxK
	 Z8epW5ZKIZZmeeuo7oTt/57Lq/r0jH3/MAJcEZJlBoBQ4YLLIfSDPw9w1D8lNj1r1Mw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073821;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=hxln985AwQqRc3rSHgLTVvKDVvDFF9SZSdKEDxFWxFM=;
	b=IeaQFFP/ZXddr1c+/QvqvL6n1ZUh/m+cLmPzAbiCUdxweWTfEPIy7GaWtvcTPvPU/FRd
	 nQFxHR2iyD36V6FmvEULSckSr6oA945lu7RyfXPQvwUYfVdKdZsEc/CnXC6lnJ93A7FeV
	 dZwW0MCwRp1P+qrCQ1BUJ3/Unk4nllmsHU6zeW4uoNTHAMiEQMaGVPAx7dcPHRLe7LhDP
	 YOQi2KlHnONSSQJNXss9III6Q30T4HJ6F4yr0/HHBAldkpo9pFj/nYycNxiRJWdXgIJNN
	 vejD3ETJrPAv5G873MGgMvQ5Fr8JCuZn6BLT3bLTcw5j9JtOksSaKiEyzj9kDYbqJFg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=pGx1sDTr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=cg3sDp9+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 6858AF80525
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6858AF80525
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=pGx1sDTr;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=cg3sDp9+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQKpC3838646
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5/FrKsGahA+
	B1P78BToKPUBey5i8SjbBdB9sdPhe2v4=; b=pGx1sDTrFsZxpkzxBaryqUhoMde
	CUouD6dxMmvmI8tfl8u2iG5RreGTKX9tkgePdYxHIvQ1iCZAGE8MCQeJRigdqxqf
	MTdoDgbEfkkNQXXTDyAe6NVJlYGp6KhoQdDK+HEqFd5kN4mB13xdLYrxUJHCI8wQ
	M2iwoP9iwQLWhJfOOEpdP5oiWOOwA4RUzJTZNKuatCQvzHkGH3JeD/xYbecPJhWP
	bUt+zwiMg+la5Xj3tD9bHxHVmEEFNlEv60g4PH2+XxgHWr3SLZXuC3Zt63iTNZgD
	4FEwtIUNqLtXeUD+FyaczdYBDwR0uH7DOSd2UW47a5VssvfjrEBLL2AFhfw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0tvnx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a37bdbae0so271665185a.0
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073817; x=1796678617;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5/FrKsGahA+B1P78BToKPUBey5i8SjbBdB9sdPhe2v4=;
        b=cg3sDp9+5+wBCzJzYmRlhik5EuIgCJqYFuDN5XkcfXQEq8o6JwwE+jzjoiLUG3g1XE
         FwB4ips21ap6ypkqBlgpE6bWeFiLtAFB5afDfwJ8rhokRz/36XGLjfBzfnRVcSp6fskA
         XdmLFStBudu7bszSvnzFuosMoXo5uFb5egJLMQYEJ4sj4ygx5EGuLsfEvPg3ZvH8GP0h
         tg9wcdNOVGyL/W2O+EusJgRsK6rnBr3s5GZRpkE8XggRyxTORzyJ/Ym5BFUe/OVk+a/I
         GTUjzKoXqNo6MkTBDFQweqs0sRlZlACfpwtwsN4BEB1Bl/8kN4pfuq5c0fRzfQxAlJyp
         /ysA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073817; x=1796678617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5/FrKsGahA+B1P78BToKPUBey5i8SjbBdB9sdPhe2v4=;
        b=yXXqgghu7HHDnchS5Cb/8SbZXjy3DiHGxFZQrmbPrfrfo9u6oA1JMlnVgEmqoYQHWb
         1gdEIs3s6k32qVztiwTyL3QE6JeDyJEQ6lZ02Nz9RYXWiFbq7wf5rDFmv4YCpzzjECve
         7BD9h8Kz163NKJcGf/a5R9n4rpEY+zuCsS2l2AKUSG2Ezkca7NQlEdYJymXnUdaiPd4R
         6VlBdfEY+tlCaGNxplTeqi+k/WMQ5pAXcGtGnxaF8C+hGE8P7xYi6Fab2JW2wmF28t9T
         RdhjQCZAiTT4y0zV+9ipNcH2z/pnTSqe9qUPUz4C23xOTO7+XtJkrzg+QqSCY7FfaCEX
         cnqw==
X-Forwarded-Encrypted: i=1;
 AL+hErExTmYH/s6V8gtIf2PlOJYKb2e0YbNE1ff70tp8kiYREheFK9IYb3Y41IPwSOahMr1+Z0RD42UVosdG@alsa-project.org
X-Gm-Message-State: APuU4Z839PecJLfNxCui4pxxBvcxAp3F3uGvrijeyQtKD3pi79S2knJT
	KcedqjMVez5SNtNzs9FoMNbpUxZ3CGIiK41EIXD4tWy11cCcH6R2TPCgTQxfx76SodRQNg9tXtE
	rZpvfOYIPd4mcXjdkPvQeA4gkO/sH8CV6WJGzYlGdO4kgIWuVeA5xMScReU8x1Kqiyg==
X-Gm-Gg: AZFdTZeBeTD3LT/WA2XQCBAyWQFEV9S5ZGvjmWQ7ho+C1xek2TNQnEN1dOkZmRENDEp
	1FYLRXyqJFkuYxEw4jaRclmBaXTO5un/ACUIBzh/q/zMiqZwS81XCFuED08/BMSJgxpzTv9bBB4
	/jTXHiCdb51+Uj3hjC2yCJ7R83s00/EdJi6hdQEGo8+3sHaiB6BlwjArraK+9zRlC2dBv/fMMML
	v5G0huAtex/J9HiHV9b4LkyJVzXn/aWVFRUd8iJEZwR2BERTke66BuspvUmJ+0BkRO95TrodoX/
	I6iF31DlXkrwAaiXAkig9Uh1UqhwOB6bvYUASXya7RNJvdmQDElm7fdyt2DfD3clgFEGXvccAdH
	S+F25T6aMRNqcn3S2wYl2oVAKtuHoTb6vsXdjdsSTTaAcA3xIsgokejVXasDpnCON
X-Received: by 2002:a05:620a:4013:b0:949:5e61:97f with SMTP id
 af79cd13be357-949bab6e361mr6476635285a.69.1796073817138;
        Mon, 30 Nov 2026 13:23:37 -0800 (PST)
X-Received: by 2002:a05:620a:4013:b0:949:5e61:97f with SMTP id
 af79cd13be357-949bab6e361mr6476628785a.69.1796073816624;
        Mon, 30 Nov 2026 13:23:36 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:35 -0800 (PST)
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
Subject: [PATCH v3 15/24] ASoC: qcom: audioreach: send static cfg blobs to
 speaker protection modules
Date: Mon, 30 Nov 2026 21:22:49 +0000
Message-ID: <20261130212258.7376-16-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: QBTWfeObFMwj64zxTs9pJHrOPhOzYilm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX0ClM/rsYwwcd
 whf6fW3lv320hCLzekogSZ0gaBUM2vcwFbkB403Ehul1RuF9Cl/YrKnqHDUajZeU1MCLWePTLYR
 cxMg/Rdf5WdAKGCW2VBh+XRn6GSGqAk=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0de959 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=OAJap1ZGhMVArrtS6vMA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzbhu4twctasm
 pzkU3CRiO6N8QUKvV7+kSD6BCTBvuRSkR9YqCPeCko89V80/lK1wiw5vjl9Zu4lyEGfidgWZrIm
 UtDYWED18RwrdeIcrom2zPjC7ulmPpfVnKzSVO1NPJ+rSwmIlkX1XNBR0eglZ4vPvkDt+ca/cUq
 yLgEVUJGreADwuoICR/zC/VOjdISjsU4qMkvVa0gqgBj2McdqXUyBCAoUqTmfSHqkxp4C1Ipzf3
 bZ4O6UXnWLlBsY0BM41O9uxpgrCFpPh/UQc1NYUCA8fSZPQc7iUfMnHMNF5lWAIejgw7K0+7Q7g
 iSGszbR+3Ua3ZaVYLL8llBvs4VzP/7rCpYjbxleqkVpU7hktFFKrnJuX1QZuJ9MieqK1S87jbHV
 3dzH3xOzQ9fWv0nl1sYWj53np9BwZVf/Ck8+WNlUZIp82+kO321FY6goGEm6rHLBe2/bdXuqX0f
 XXrO7cxc72h6rNVsgQQ==
X-Proofpoint-ORIG-GUID: QBTWfeObFMwj64zxTs9pJHrOPhOzYilm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: UPJGJDQ7GHAVNKK532LAWX2A62WIH76D
X-Message-ID-Hash: UPJGJDQ7GHAVNKK532LAWX2A62WIH76D
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:25 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UPJGJDQ7GHAVNKK532LAWX2A62WIH76D/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection modules need tuning parameters from the topology
cfg blob, which is never sent to the DSP.

Send it once the module is configured, in small SET_CFG commands split
on parameter boundaries, with each payload padded to 8 bytes as the DSP
expects. Every record is checked against the end of the blob, and a
malformed blob is rejected. A blob not laid out as parameter records is
sent whole.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 139 ++++++++++++++++++++++++++++++
 1 file changed, 139 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 070100627809..436d33ea568e 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1949,6 +1949,141 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	return rc;
 }
 
+/* Keep each SET_CFG small; a larger single parameter is sent on its own */
+#define AR_SP_CFG_MAX_CHUNK_BYTES	512
+
+static int audioreach_speaker_protection_send_chunk(struct q6apm_graph *graph,
+						    const char *tag,
+						    const void *data, int size,
+						    int chunk_idx)
+{
+	int rc;
+
+	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(size, APM_CMD_SET_CFG, 0);
+	if (IS_ERR(pkt))
+		return PTR_ERR(pkt);
+
+	memcpy((void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE, data, size);
+
+	rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+	if (rc)
+		dev_err(graph->dev, "%s cfg blob: chunk %d (%d bytes) failed: %d\n",
+			tag, chunk_idx, size, rc);
+	else
+		dev_dbg(graph->dev, "%s cfg blob: chunk %d (%d bytes) sent\n",
+			tag, chunk_idx, size);
+
+	return rc;
+}
+
+/*
+ * Walk the parameter records of a cfg blob. Each starts with the module's
+ * instance id and a param_size, followed by its payload and optional zero
+ * padding; a parameter smaller than a word may come without a payload word.
+ * Each record is checked against the end of the blob. With @dst, the records
+ * are copied there with their payload padded to 8 bytes, as the DSP expects.
+ * Returns the packed size, or -EINVAL if the blob is malformed.
+ */
+static int audioreach_sp_cfg_walk(const u32 *word, u32 num_words, u32 iid,
+				  u32 first, u32 *next, u8 *dst, u32 max_bytes)
+{
+	u32 pos = first, bytes = 0;
+
+	while (pos < num_words) {
+		u32 param_size, payload_words, avail, rec_bytes;
+
+		if (word[pos] != iid || num_words - pos < 4)
+			return -EINVAL;
+
+		param_size = word[pos + 2];
+		avail = (num_words - pos - 4) * sizeof(u32);
+		if (param_size < sizeof(u32) && avail && word[pos + 4] == iid) {
+			payload_words = 0;
+		} else {
+			if (param_size > avail)
+				return -EINVAL;
+			payload_words = DIV_ROUND_UP(param_size, sizeof(u32));
+		}
+
+		rec_bytes = APM_MODULE_PARAM_DATA_SIZE + ALIGN(param_size, 8);
+		if (bytes && bytes + rec_bytes > max_bytes)
+			break;
+
+		if (dst) {
+			memcpy(dst + bytes, &word[pos], APM_MODULE_PARAM_DATA_SIZE);
+			memset(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, 0,
+			       rec_bytes - APM_MODULE_PARAM_DATA_SIZE);
+			memcpy(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, &word[pos + 4],
+			       min(param_size, payload_words * (u32)sizeof(u32)));
+		}
+		bytes += rec_bytes;
+
+		pos += 4 + payload_words;
+		while (pos < num_words && !word[pos])
+			pos++;
+	}
+
+	if (next)
+		*next = pos;
+	return bytes;
+}
+
+static int audioreach_speaker_protection_send_static_cfg(struct q6apm_graph *graph,
+							 const struct audioreach_module *module,
+							 const char *tag)
+{
+	u32 size, num_words, pos = 0;
+	const u32 *word;
+	int total, rc = 0, chunk = 0;
+
+	if (!module->data || !module->data->size)
+		return 0;
+
+	size = le32_to_cpu(module->data->size);
+	word = (const u32 *)module->data->data;
+	num_words = size / sizeof(u32);
+
+	/* Not laid out as parameter records, so send it as the topology built it */
+	if (size % sizeof(u32) || !num_words || word[0] != module->instance_id)
+		return audioreach_speaker_protection_send_chunk(graph, tag, word, size, 0);
+
+	total = audioreach_sp_cfg_walk(word, num_words, module->instance_id, 0,
+				       NULL, NULL, U32_MAX);
+	if (total < 0) {
+		dev_err(graph->dev, "%s cfg blob is malformed\n", tag);
+		return total;
+	}
+
+	u8 *packed __free(kfree) = kmalloc(total, GFP_KERNEL);
+	if (!packed)
+		return -ENOMEM;
+
+	while (pos < num_words && !rc) {
+		int bytes = audioreach_sp_cfg_walk(word, num_words, module->instance_id,
+						   pos, &pos, packed,
+						   AR_SP_CFG_MAX_CHUNK_BYTES);
+		if (bytes <= 0)
+			return bytes ? bytes : -EINVAL;
+
+		rc = audioreach_speaker_protection_send_chunk(graph, tag, packed, bytes,
+							      chunk++);
+	}
+
+	return rc;
+}
+
+static int audioreach_speaker_protection_static_cfg(struct q6apm_graph *graph,
+						    const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "SP");
+}
+
+static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph,
+						       const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
@@ -2002,12 +2137,16 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
 		rc = audioreach_speaker_protection(graph, module);
+		if (!rc)
+			rc = audioreach_speaker_protection_static_cfg(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION_VI:
 		rc = audioreach_speaker_protection_vi(graph, module, cfg);
+		if (!rc)
+			rc = audioreach_speaker_protection_vi_static_cfg(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
-- 
2.53.0

