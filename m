Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB205606A33A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=AtpvtiW2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ny30Y8Im;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P3ZK+Psh
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5C5D960426;
	Wed,  2 Dec 2026 11:51:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5C5D960426
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208691;
	bh=7FxpmdWfwmIy9Q+txPB76F+jv2zFhMs7n5IeUdwwSKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=AtpvtiW2EN5yh3MCJXLUpZSJdFcuKoQZ4By+ePg59Izg1SCg6nNTmxPchUPlzPflI
	 u/C7Fys5UsmWKZ145gH9gKmiGs06/c+9jBrKxk+j2mxGSFzcQLDEhDjVUk8q3W19RY
	 WK1lAOHJ7HbADAC24Hr7xS3qMCVYV7/5GcVx99LI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1841FF8060D; Wed,  2 Dec 2026 11:38:17 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4B51DF89B16;
	Wed,  2 Dec 2026 11:38:17 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 30B0BF8025F; Mon, 30 Nov 2026 23:40:44 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796078438;
	b=i8JvAKgp4Fr3SHYiAmAbp/sAjUEh2ZbPwXVSA1czzV7q8Xt9QIJvfKaJVM6yUcY/SREx
	 pWRpQbaEnJTVtDyMuYdBMRPV6aZHWa5MKTTUUleTYbU2SVfN5ww4Pm7GVSVN1X3lN3HVS
	 JSzejfiBbHHsfSXER7QQrspROXBxaYmQuhPcHnGOPvvhqjPsfxqyAE8nYTLds22EWkX+W
	 vuHKlgH/7Qya7OooesyLFQnjsYCjBWh4Vr2cA9Hyk7gQ5IeVNiU9q+TitCzgT67LLsoi6
	 4Sz1mMB+iZpXW7I/l3GU+bPeFWn0OBO+zXxLaHRCDwrGPEtUsmLOirC4kuHeE/4nISw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796078438;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=7FxpmdWfwmIy9Q+txPB76F+jv2zFhMs7n5IeUdwwSKs=;
	b=ZvcKHoB/e6Xp231DS4lDUQPMzRPiKIyxERx+fksGRVVwrM9lb+9HLqcLzOXAdaCWEW2m
	 qp5oZ/0whLQuo60w4skL/SiCq4dIak/pA4WVo7C+1+GNMetHTu7WmSEKYiae1wp6RE8vg
	 jae8Qh9KlKMc3zq1vhgQjvsTxHgkSkVBwbBi43JmMDdobTAtvM6zAvONHcxnGwaPFiWEn
	 HpOcUXX5aiVYFR4s5kQfMSX+KTjW/xN+07rtA3NLDDfBmkuDbwFzou/frFGU2rstTQuxN
	 iQldfwv6iccehonlEv64bG9HB1uPuu2Lj18yQLPo9doLG9P27g6XWynDyI1JyEeQKnA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Ny30Y8Im;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=P3ZK+Psh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8A488F8026A
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 23:40:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8A488F8026A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Ny30Y8Im;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=P3ZK+Psh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQMLd3186513
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:40:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ef623tSo4X6
	H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=; b=Ny30Y8ImajJnmCMied8asSoEok+
	zSOsw8uyg04c9Jf4HMr7pLq3u4H9ycx2VMjWD/qRMNJw7Tthzk0u88x7J35QWRnn
	wIBaMmC/wzwS6zLmetg5egeJ3pdoASQ4DUD8N9A41UuFF5WUQogy097IBJLLR2dV
	MBumbFYt9ifPN+a2IwZftIwO9LJbrSdfNdsA6NAYv3ZGdTF7eHkqZOc2dGweceyt
	6D5ia3URrvXEvUTLQWRW52SR+2xMV41wOpfg/h+bpzWGVgUhB1ilLScvAsmD3Nk0
	tBSbABW14YHyMOUZTm4QXEZbPrWLo9dAcrMe1DL9OK3bRy652fYzOSXfPMw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfuhm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:40:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-944138ed63fso1128506485a.3
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 14:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796078434; x=1796683234;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ef623tSo4X6H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=;
        b=P3ZK+Psh+DV8PIFfbXah5CfjMu4spbld5JughCXuy5ilc0kX9uyqXDHp8t4o8yUjlJ
         ZfdXpriTtXdsbk6oJOtuRWtI/nWdVHDomYzshQgZ95B37O0ql7CtvuEv5BvUo32Zy2Iu
         VthA8Nz3Pqc3zpd8NOxrZebYV+/yCkARRDh1UsWTeaWLVyqRkFohV3jSv32SvsJQvOy6
         omUT3YFhUG8P7YTliFgsRKIPymAPlxXGLmTehtQCGk4652PT3ljI2qu+vnkkkI3URHdw
         kNpyWuSniFOSTeLnRrlyVDnuQKHiSLElwUiUub6IvuK6OV0v8D5lWd0g5uQdqT58TxTS
         xqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078434; x=1796683234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ef623tSo4X6H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=;
        b=f4Af71dnnPrXVQSBJeITfoxrRSoWvkpQ6QcAwekQCr+rnxKfRIii0jp+SxrbHUJDmc
         ZR+PUAhooeqxPyavkH6SX/BVacm2pt0fD12T00b/uWAi/QDWWo1xAWqld74PvT4M9BMC
         OuX4EPRBzdBlCYcRFMg4Cn5ymo1VGxojZhde39CPjEqL70+fM4Tx5MgNPFjnxZpZwpJz
         UjaSZt2cOkAFtj3QrhaPB2OPdt3rKbgQqHg+3ROVtxUSO6EOvTWeVtJ0cZN8idgI69qM
         5HQ35fMSiLREU45rdYlPEYts6T0FH+9RiiS/4lOGK6vcy6AC02dVFWNaAFIZi9tavzUr
         +JLg==
X-Forwarded-Encrypted: i=1;
 AL+hErHEaoMSulLBEpma/iqgQbAFwrvxS87LMwmB90iEb1FdDfkmR7cW8L2IjOWBVgU5MGYYWd8U+n2dE9aF@alsa-project.org
X-Gm-Message-State: APuU4Z+gZB0vsf30wz457N/7lSRvruhd4WsnH1q6U7rrba3zjZ5dZphD
	Y5b2sVKu24kKuq330v/RJZieOABq5RD8FBTgs806xcQYSPx88C7wWNzvwJ74ZnIq1Ftb1xUPT2q
	4Zh1S/W5aqnjDlSHApMkKQNVgcXQDQOC7f8/s/ivB8OqIJptcvnXUCNXAyiwbEN7vNQ==
X-Gm-Gg: AZFdTZeyi5dgTgjb/q7iaTxqgOkXZ/L33GNu3wgQdDKFVwC/yTa4qNk2P0gd51kE9YY
	AiQCosaZlxZJvvb1ziYURknT4EE563J7Zp2PkYxOwl1m0KDnv7UTALe7FyQ1FJAWjDq84wP5iE0
	KBHdslfn/Lg0bs6prXscWv5EktIHpSEPzy8A9es0/cp0jUzGBOG+7NlK3Y3yHWGmRoiI2u28HaJ
	+Jr2bqEcUQdqGrja6F+5MqCuMMx1e29hn8nIVYkqAQfYVYZRGyrEvDwy1K74GNVwPZKg7WZ72Xj
	VUVgyXRUIfjXDcBYDeKCG/4PdfMRwsx+1/x/pTpr/eLCcV9hMjkj6lCf97iDEWqPQkWu0LBtLde
	lJVXXe9Mf3Fob5ni51H4JiQ738aU6vrtQeiBBZri11l2rn9yhqD+CknXvcY/YdKKc
X-Received: by 2002:a05:620a:2844:b0:943:b019:f011 with SMTP id
 af79cd13be357-949ba9b3e47mr6860204985a.28.1796078433951;
        Mon, 30 Nov 2026 14:40:33 -0800 (PST)
X-Received: by 2002:a05:620a:2844:b0:943:b019:f011 with SMTP id
 af79cd13be357-949ba9b3e47mr6860199985a.28.1796078433420;
        Mon, 30 Nov 2026 14:40:33 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb42absm66697503f8f.1.2026.11.30.14.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:40:32 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>,
 Mark Brown <broonie@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] ASoC: qcom: sdw: use multi-direction stream lifecycle
 for prepare/hw_free
Date: Mon, 30 Nov 2026 22:40:18 +0000
Message-ID: <20261130224018.20359-3-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX+teSknEphcK6
 pqO4T21plkeoEZvw9m+4ymPYIps9TDyvhP5FgobviAJ+FeLcyGQSNcOBHGR5ClsqAo0o+4i1B6G
 H4z3acQG/a/LcFjxzgqhcyHQ88h8qSU=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0dfb63 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=_esJVPoJreZ_Vt4M-eoA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: SJrOqttutHZwVbUDZp8R1wvH5aDREOKZ
X-Proofpoint-GUID: SJrOqttutHZwVbUDZp8R1wvH5aDREOKZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX7oOLfQNjC60s
 t9H2EEhehCghzjHQYVbjA+1AsM2vtdEniKNRNTnmYYUonRSafUo89vGXEp/W50A/02p2KTvlzYt
 Poyl2uqb2IvmnJCr63ocItUfvDcVtCSIeupaNLngLdf9USNeIT379Hhok/c3EEm+JBbVlIDXgcm
 JlXNx39CyyUPZqXT5ceR5oPktJE5th9/LmiTxuapjGWktB6W9GD7SFsVgQKDQMI8CVGE5cnVnII
 GQBs/8nB+1qVl//R751iwedrbKkefNlCo/vUP297Pm+YDgAgpWx29wTrHdqHvPp6Ze86siNkRcn
 TcXSza35QqebZb+6vu63wYZhfJ74jV6e8tHt8HizxdDhDCFYD4J40dIAgKmxtmZ6pVsceF53ta7
 IjsvRUZRzwilrYhsiFxzG/Ox1YDJeH00Re5ybdLbYwIeO1EKDY4eNuTb/de0PQQK7gqXcr1bzOP
 tDa9SrI9Brf/xrWGwoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300091
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: MVNBC2RMRQZ7R3F7KQMFS7ABQUTNNUI6
X-Message-ID-Hash: MVNBC2RMRQZ7R3F7KQMFS7ABQUTNNUI6
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:35:46 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/MVNBC2RMRQZ7R3F7KQMFS7ABQUTNNUI6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Replace the open-coded per-direction handling with the multi-direction
stream lifecycle API. Single-direction and multi_direction_codecs
dai_links go through the same path, and the hand-rolled rollback is
gone.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/sdw.c | 113 ++++++++++++++++++++++++-------------------
 1 file changed, 62 insertions(+), 51 deletions(-)

diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index 82f1c47a788c..1ddb6c3fbc0a 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -203,26 +203,50 @@ int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
 
-/* Prepare+enable the SDW stream for one direction. */
-static int qcom_snd_sdw_prepare_dir(struct snd_soc_pcm_runtime *rtd, int dir)
+/*
+ * Build a multi-stream covering every direction runtime that this
+ * dai_link uses.  For a conventional single-direction link the multi-stream
+ * holds one stream; for a multi_direction_codecs link it holds both
+ * directions.  The lifecycle (prepare/enable/disable/deprepare) is
+ * driven through the multi-stream API in all cases.
+ */
+static struct sdw_multi_direction_stream *
+qcom_snd_sdw_build_multi_direction_stream(struct snd_soc_pcm_runtime *rtd, int dir)
 {
-	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *sr;
+	struct sdw_multi_direction_stream *md;
 	int ret;
 
-	sruntime = sdw_find_dir_stream(rtd, dir);
-	if (!sruntime)
-		return 0;
+	md = sdw_multi_direction_stream_alloc(rtd->dai_link->name);
+	if (!md)
+		return ERR_PTR(-ENOMEM);
 
-	ret = sdw_prepare_stream(sruntime);
-	if (ret)
-		return ret;
+	sr = sdw_find_dir_stream(rtd, dir);
+	if (sr) {
+		ret = sdw_multi_direction_stream_add(md, sr);
+		if (ret)
+			goto err;
+	}
 
-	ret = sdw_enable_stream(sruntime);
-	if (ret) {
-		sdw_deprepare_stream(sruntime);
-		return ret;
+	if (rtd->dai_link->multi_direction_codecs) {
+		sr = sdw_find_dir_stream(rtd, dir ^ 1);
+		/* Skip if no slave registered at hw_params (e.g. VI off) */
+		if (sr && sr->state != SDW_STREAM_ALLOCATED) {
+			ret = sdw_multi_direction_stream_add(md, sr);
+			if (ret)
+				goto err;
+		}
 	}
-	return 0;
+
+	if (!md->num_streams) {
+		sdw_multi_direction_stream_release(md);
+		return NULL;
+	}
+
+	return md;
+err:
+	sdw_multi_direction_stream_release(md);
+	return ERR_PTR(ret);
 }
 
 int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
@@ -230,6 +254,7 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct sdw_multi_direction_stream *md;
 	int ret;
 
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
@@ -245,32 +270,24 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 	 * accumulated resulting in Click/Pop Noise
 	 * PA enable/mute are handled as part of codec DAPM and digital mute.
 	 */
-	ret = qcom_snd_sdw_prepare_dir(rtd, substream->stream);
-	if (ret)
-		return ret;
-
-	if (rtd->dai_link->multi_direction_codecs) {
-		struct sdw_stream_runtime *sr_opp =
-			sdw_find_dir_stream(rtd, substream->stream ^ 1);
+	md = qcom_snd_sdw_build_multi_direction_stream(rtd, substream->stream);
+	if (IS_ERR(md))
+		return PTR_ERR(md);
+	if (!md)
+		return 0;
 
-		/* Skip if no slave registered at hw_params (e.g. VI off) */
-		if (sr_opp && sr_opp->state != SDW_STREAM_ALLOCATED) {
-			ret = qcom_snd_sdw_prepare_dir(rtd,
-						       substream->stream ^ 1);
-			if (ret) {
-				struct sdw_stream_runtime *sr =
-					sdw_find_dir_stream(rtd, substream->stream);
-				if (sr) {
-					sdw_disable_stream(sr);
-					sdw_deprepare_stream(sr);
-				}
-				return ret;
-			}
-		}
-	}
+	ret = sdw_prepare_multi_direction_stream(md);
+	if (ret)
+		goto out;
 
-	*stream_prepared = true;
-	return 0;
+	ret = sdw_enable_multi_direction_stream(md);
+	if (ret)
+		sdw_deprepare_multi_direction_stream(md);
+	else
+		*stream_prepared = true;
+out:
+	sdw_multi_direction_stream_release(md);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_prepare);
 
@@ -310,7 +327,7 @@ int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepa
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	struct sdw_stream_runtime *sr;
+	struct sdw_multi_direction_stream *md;
 
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
 		return 0;
@@ -318,19 +335,13 @@ int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepa
 	if (!*stream_prepared)
 		return 0;
 
-	sr = sdw_find_dir_stream(rtd, substream->stream);
-	if (sr) {
-		sdw_disable_stream(sr);
-		sdw_deprepare_stream(sr);
-	}
+	md = qcom_snd_sdw_build_multi_direction_stream(rtd, substream->stream);
+	if (IS_ERR_OR_NULL(md))
+		return 0;
 
-	if (rtd->dai_link->multi_direction_codecs) {
-		sr = sdw_find_dir_stream(rtd, substream->stream ^ 1);
-		if (sr && sr->state != SDW_STREAM_ALLOCATED) {
-			sdw_disable_stream(sr);
-			sdw_deprepare_stream(sr);
-		}
-	}
+	sdw_disable_multi_direction_stream(md);
+	sdw_deprepare_multi_direction_stream(md);
+	sdw_multi_direction_stream_release(md);
 
 	*stream_prepared = false;
 	return 0;
-- 
2.53.0

