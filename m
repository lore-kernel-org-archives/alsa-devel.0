Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F416D606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=QSeGpz1l;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EKRVxCXG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BIrTWLyL
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 72D5D60709;
	Wed,  2 Dec 2026 12:00:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 72D5D60709
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209234;
	bh=iRy2eNm9LWuWw2d+TBXqODna2WnklEFVIwnu+/5HENU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=QSeGpz1lxGSEkAk/eP4d29BqM29KMVfsqdGbGMJFhjfBOHwoDHZXI+8uGTevKS+vK
	 jlu/YuB72xs14i/sWNR0uh1XLX8KAA6Nkty/q7VH+gZ2f275JdfElafLtP4fcvbc1i
	 O90IMd5N64K4kwyJkZTIr3XShAPiBoO39rFs5Bfs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 772E1F89E1E; Wed,  2 Dec 2026 11:41:00 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id ACE77F89E11;
	Wed,  2 Dec 2026 11:41:00 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8B057F80589; Tue,  1 Dec 2026 13:48:50 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129316;
	b=iCQcexNIt8vkd4VA/M0Gm0TPq4hmIdrGGxYO72MBFGTPZ4rcsNJ4txsOjG2J+v32Iu9G
	 ZXKD5+OVha+VIFVQEhEecnmQQw9eSngDUD5h+L3mpypIZn8FZKlx2t7LAz+cxQrj4Ln/4
	 By0pWoIKlaNbGG6pL8jwcTWSxQNuKwB/Ay4PBRSirlGtEYc32NsZ6YQyLgkjZQ9iOgTZa
	 QOzSjT6DTbFui/xUb4nLFaPBzcz/OzuWL8NBXcdCpxEa/PTMg+N4H2y6BtDGrMq4YVqXE
	 XfDZC9uqPTK0IY5u2BURLrGqdmBPeAjwf/FM/L3rigr4m5ZCAm1mb/jk8rLjXU+LslQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129316;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=iRy2eNm9LWuWw2d+TBXqODna2WnklEFVIwnu+/5HENU=;
	b=Ex3CHOvI2YqIFcfDIVhxaLmeA1IFz9E0u219N4jZ2ANrC6seVY9qJ8GlNFX0pX/EC+Su
	 P/YXUHumfzwf70i2Rn8DLGRiyzFgA9X3bj2gepWu0F+p6uSoti15myVNLVuh3cl2XXhAH
	 PCvudZzUFRIXBs3NFHZKkCqo4qXF3XymVRMV40fAML4yIUiKrAEUgT2ZcruDoMh6myE71
	 qHAHlHMyhDuYTr0c+jmfXIBDcCFoG9chfYNtcUj92zOH5loavfas6pSFCUgo1oFkiNOi8
	 kpLMFWck/DP3o/rhzfG9kSMxo/hwezjJdlvIFZxmX/1/IcXdHSlPcg8hLlBXwLPS0ng==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=EKRVxCXG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=BIrTWLyL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EF525F80589
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EF525F80589
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=EKRVxCXG;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=BIrTWLyL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQ7Rw3856881
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KPql1Y/uLju
	b4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=; b=EKRVxCXG3FXY7vnzvNGcb1UKfNw
	CdFjrO3ZoKrVKjBzc2vofEaDKgup03dj1NquaI83PnQDj43QUQhzFzTfRI8HM94r
	ZKhbCbFWpyF4QN/UssIXDUs/YL0KJ6/2E8EPsEk01vVd47kdyTvIiTMt7ElSpr76
	Zex2EGCK4djprIRMOvsotc6v0ggf2I6aSoWp6dMWDhqtb00sN3NexuRve++bSgAO
	3StN4x4CCRIVIiwnQVHnqcXJZ5xhJ9KAYzWJC2x11Gfcptgy6co5jXCh6/Pb6aLw
	6iZGJxmkNYqEh5bbZlW2qiQSrHkuz4Gd8adGSgQg4E5VUCAYuCF9r+y24ww==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14md-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-947a607ec40so1200632185a.3
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129312; x=1796734112;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
        b=BIrTWLyL+EGIaoBoBMo2sEB36OyCASGjZputcjY+V8kh3KPqyd3XvL7nIYwENCvpuD
         uvSnIpLOIO1w8MBN04OmHlFGoV5YfYZBw9U8SY/1Ba5CyJ9PiE0JEBtI7AhmifV8n06U
         2GMb6PuQrUBJCQf9sRGp6w3LFYkHryjS/VxGJZbRKbIezutKys9ZlHerDk7txuuWOfls
         dj2bf98L+qK+l+Oi8yk/uxKh3pQhNah8sHhhdcalkzvLWgyaZmyC+K8OoJ85f2lqdLh7
         8qRLg8rXYgM+K1jzHGnlDYfVnGtQCMikZT0ES2seVdH1uFpI2uuVTGqokOckZ6tBJKGa
         n3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129312; x=1796734112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
        b=KeurvDyz82QjamkBR1354swF34u4pI3pUEY0G9+gCXl8MrDYOxkdYujX3jlbt7stLg
         EvPgXRSuH0w3psHueyc9OeqiYiMXF0ehTWY+7vcDibb60JEC+svezKv3pzWUPah6Cv0J
         fFny8/Nzmo5UT++jsW34VUsmePwijG4zk5nG5QidO/VlzpiFqi863iNJZAdpLRKGJR6X
         4eorMep8qol07DRkoRlmu0MTx6W8ztfgppK8m2LL2/TTyi0y4nPuVtI9WnDc/jc5Hd8f
         LNBe88fLsE9X4oQt08CYuDJvsjwSYIwmcI7nEjjz/vHANOWCNj+EcWbrcb22I7xTO3gz
         fQUg==
X-Forwarded-Encrypted: i=1;
 AL+hErGEzHPwDhSQTiLfG6dVpNoDW5xsDhyxMFIM7Udx8ALmy/1SBTzw8S3EhIVReOo8rPUqSYXZOr2cZgPr@alsa-project.org
X-Gm-Message-State: APuU4Z/b7aPTJUSGZGzxTPwOJ4P6pJ8w3CxDvlYffYML607xTISBc4Bz
	8j78Uj+kNvj6JXOmMW6Vx6YLsYJYaThr3dm5lJu6T2XpqmeYg/KEfBiY9neviHSUJvYvV8HO8mU
	jSLM5ipIJY/BU5LHP2uKy86PNlylWh2vIshxcn6D5v36X3Va0DoKDjbMk0er2z2+vEQ==
X-Gm-Gg: AZFdTZdaOZz0/dq08M6uWW9R0rKRcp+PaMCm83M4y3dGrI0rJ2aALrgeHTQI4+Bi2I+
	MP6lvgwiTZ3oh3uYENIz3MawbSUvdN1sNBHMuQkJ7SrWyNfn9dEFn/I/Zd2ro+hMvjjB6FOQSZn
	VfBHvDrzB3zyf+BAdmjcfZKV2oVbxFHvjf5lxJEqCv94FCUa+0XAfLhMdHKg67/cbUPFPXeIxQu
	lXXGDLe+6kKnsCgVv07fG52fIr7tT0UYlrfvbhFoFHpj9kPL9HjOyCgGthdjY94faA6/72pPa0p
	xACirfEPq1F08KH7wCnF0olSaJDYsyypY4d6ZbXUfcg9qsrhgdB30VyNY7CsySryoZ9rYMQwJpP
	FhAkWuUhl7wOVNH+VJo87+ANJJB2C7nwCbD+ZVj8h/pRAdle2o+M1jfzDXr2u33Yo
X-Received: by 2002:a05:620a:46ac:b0:944:3c5:ffd8 with SMTP id
 af79cd13be357-949ba9f610emr7440082785a.35.1796129311763;
        Tue, 01 Dec 2026 04:48:31 -0800 (PST)
X-Received: by 2002:a05:620a:46ac:b0:944:3c5:ffd8 with SMTP id
 af79cd13be357-949ba9f610emr7440079085a.35.1796129311281;
        Tue, 01 Dec 2026 04:48:31 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:30 -0800 (PST)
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
Subject: [PATCH v4 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI
 media format
Date: Tue,  1 Dec 2026 12:47:46 +0000
Message-ID: <20261201124753.196748-18-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: FkL3a3grAP0WrjxzMi9UhcfQKa8ID54y
X-Proofpoint-GUID: FkL3a3grAP0WrjxzMi9UhcfQKa8ID54y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX+y8/6QXPM7Mx
 5qNmEwOJf90OXT3OdraSqkdhQbg2n1a0yZQn31yBPM0/2B5WDbmTnQ0+Sm4/c9ZjJ2kqO/2zX2M
 hgkfRfIBdBSIYBdPTokb8qWweEpCtIYJmtDsPnoZbd+QNOmw50HvgY1jRr53yqJmZG61/jYZTUs
 OmFPrPo1sE7JwqGsfIOK0x18vxO57rx+6yFUVNjheabYhV7j8B45nFYIwdRrX6DYuRDR4j+aFEG
 L4evYpwOeJj9uVXjM51+zU0KAul+M28hXXEoaeQ5/QzTj0xwM8k1G+VwH2EltemMUiN1kvRnQu1
 4Q1uw6Ti9U9+6n4nvK1ew8SCCs0Ggt1DslezNzbxWu60gH7DG6SXB+NwGrRuMCXZMQF4JlcRfDp
 Hc2KJAkdnxk/dbbdoJE+RzH4wMbfypKeIkO8zgr9KPuNWLUkkFdJC3AKiRdC2zmehPMdtSDTz3s
 fK9Jl/v7Aiv7NBMBYiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXypGWpcVvkeNr
 eFrwRsRJIupm5K43S2S267FUCtJFfC6ba9kklgD4nkA8whBlixFlmBBJ0nDAbuyLHvYGX8IDqNd
 HWVX8EevwkvFvYFed5FewPPM0/7KyQE=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec220 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 4G7J7ROFPW6R7AXVXATHVOQ6LIZASXCF
X-Message-ID-Hash: 4G7J7ROFPW6R7AXVXATHVOQ6LIZASXCF
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:57 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/4G7J7ROFPW6R7AXVXATHVOQ6LIZASXCF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 2c1ff8e65b67..42e542f30591 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2058,12 +2058,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

