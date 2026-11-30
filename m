Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87385606A33D
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=lfnkRGHq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZ4bFOLo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hp3Jkkid
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 38167604CF;
	Wed,  2 Dec 2026 11:49:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 38167604CF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208563;
	bh=OuSxTYuai4BnS3YxpoJNo8mDkt5Kfm1wORFlXIC6AVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=lfnkRGHqi82EdzqItHPlD8ATr+1sKcVJVsVVOrNs70yo+dkpXOrEQWWjJJSmFefuN
	 wKUxv7OsHCm6OYkwNwzDvV87kqs9NgHGMBaRcayxT59q45X8ew8kF5grpAxWDu2Bzl
	 G01sIK9FR6Z1jWFkb+oAhRMx9X9gOxCRjZuVpKvw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E1FA4F89A68; Wed,  2 Dec 2026 11:37:43 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 618A7F89A73;
	Wed,  2 Dec 2026 11:37:43 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 59FB9F805EF; Mon, 30 Nov 2026 22:23:53 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796073830;
	b=j7MhoG6qLVhY2mwXOPswxuaak0X7z95aGil2K/ZMUnRpYgc6T7oEH5JNknXgW4Mz7qLN
	 /ISkfFFvn32NdQ8ZauEIZRKVLW7T7DLRrQxrRxcKJJsMLCE+1qYAGga1dVoeHNlTkhRKW
	 wlQRxY+mp1iK74zosWwAqVcluWP0jiWBu/cjAIn9hQwv4Es7ExNvW2lduzS5E3a8e0t3c
	 DPu9nlzI6hdazKYdfQIUdYL+LoCxwNbELjMCUPas2LuI7pOK7b0ZNXdHif4nSWUmSk5En
	 tUWkatEHdB0YYnjStAfCdnLhsQ5rQWKuxFg7w2Pf3Lq7pvluP0GbkNFguOslUbhf+yA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796073830;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=OuSxTYuai4BnS3YxpoJNo8mDkt5Kfm1wORFlXIC6AVo=;
	b=NMRzP/qLW4cypo7rRPmZDWihXeSROeSYDAeaHLk5oF0A2iEORR4bpJ1jo+y8zhyp14Vp
	 kcAYP1JqFOOshpx16vbkD9737a+7NKb8bA6rdskt7KVIPCxt4sJvdmDJOYh0rJ+I9Algu
	 7ShMOlklZXUCrjINa1wGct7ZDI2GD/peMchCIliHc7koaLGnT8ep/wntgIHTAiJYlYB0Q
	 tU2VhOzD4HSdH9ijNmckrt3kEHIPmrYA4H6xSjv83yPoLscWeHI43uw87sL0WuaYflHRJ
	 VZrNty23u0/3gZ39tsU+122i1vf+KoE4cQXf5YP1TKOMuR6uj/BNWNmqqorGFhPTXiQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=TZ4bFOLo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Hp3Jkkid;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 721EAF8025F
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 22:23:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 721EAF8025F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=TZ4bFOLo;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Hp3Jkkid
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKRS4l1194906
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=F+L21FTarZ4
	H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=; b=TZ4bFOLowxWy94xZ5UWCamJta5t
	t7VLc9bnxsnAN7PeHgo6xZ7K/twIsZNYwYfhzOMREJZKiyBCzP1/7aRUS0j9Axry
	lZXbBtwvu0aBSnsmMpHm0JUEpK8TIh4fVz5GbEwdr4pC9Cu3RSm1eXM9LKXD+gu2
	PS7fsFL1pByecw3kjoCAr5OJeq65JhQ1QFKCJXB8McMavTWdXhc9KNHp9qVagmNr
	X1mXZPpDASUdw7eMGl2tN8mpqDBya8T+w1o1+ZPXOHxYmkeEQdlVF81JhpFDyOKf
	AmKG5Qt7q8f1j5Wkx2i3e5ISlvclyXdteF018ZK/B+2W/e/9yQkUTis8Y1Q==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphs53y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 21:23:47 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9213e04641dso212861736d6.2
        for <alsa-devel@alsa-project.org>;
 Mon, 30 Nov 2026 13:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073827; x=1796678627;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
        b=Hp3Jkkid8A2pX2JdJ42gSkn45VesR9PmGGN5/axo5RbrUhP76QQGr4PG5XRfk41GTR
         YJCQBSaq32hULgXMOwGmhRgocDlPyxe99XRqWRHl54PKt38SaIVq3yJfPlqXaX2Ruybp
         ySGvsZjgvrJsuBXO+FW3qp0pTmnvWsacZpEZVLJchnsk5ZvLFDxwj6GkbszXOZafvxo1
         MaDqJvMj0dygAr6S/+Fu1CAF2aJyFAwJAt2mK+J7lhOnR0RXy89kSJ1ZxnK2S1mbn5n8
         T9ctWjBlEcn9EI4e5iHClBC4LCHFIRm+IMctpYViUJmEmm0v1Jxd8rS2+AZwhuPw+OVl
         v84Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073827; x=1796678627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
        b=p0VI4LOkhkerRs/8OGxhG3TQh7VIS/wP18zn72YsF8E6AeOeUlozSHfnf7PWvkfuMC
         N7tk4GV7gjwiu19J+6K4GQGhrlx2mQoBz5S7HFRj5dLl4bt9XJZaLRo7p3z+pNc/yfCX
         KC51K4RK/Ggf42pdP8fbxHh4b99UV8VmnmGgKrdEPThxy3JkDBNrzKp8L190Qjr5+QD7
         IrFeWTGAXs1TiRvyrKZFm/HBZTtrZ28gmcEDViAl8cKgIT1gq1SXJQT9M5HvQfDWbBHX
         qlLhIA5y+EDl6WiXwhhXC03zm+n7+KTtqe7xC9zg+MaFJm6k8xhXJuVypLNIQa+zLffv
         gpCw==
X-Forwarded-Encrypted: i=1;
 AL+hErFuf3fAOpgKT8mxEU9nWsTIy+0DvpsdPIfmph1+YgX8b7Sc6g1IVNbV0zC/BsOPLOqLv5iV2J1nPvOp@alsa-project.org
X-Gm-Message-State: APuU4Z+OHvsjteMIevwoevZiwdHxVKPtDTy+OHuSPE/tOWuyFzTnCj8h
	nJB8vWzzL0jovT233Obpwov5nvZlBj7dgYLB6R/MWnaaLwNu+6JZYrRaT4KdUCj6TxmjtP3WePP
	R7Ffaegi/umg5ysg4LaKX1zHdfOj12FosswgMrKXA134iFWEyPjPCVlz1CsoOF76Pdw==
X-Gm-Gg: AZFdTZfzt6ZiybYzvJFpVumhpVG2htH1sCK20eK7Le0cMVYGLoGJ38LpP+XWKrswfOB
	pC1L0tS1JTU4+MbUdJn6wc7ArixAHR9Xz6Ak9GVfqpCJa5XmCiAhKmbp9E3orpvIQLmnCEjDSJF
	avpmwqR4h8k0izFodaP4FHX1+tRihrW3cqsHezaQeBmfvdR6Y+lUMsYjaW+8E4mlRWqGR6Azvbf
	Rt3lfnKzdqgaRABu2jnN6ZV0aAj8DDZ4kNHMlgAVLCaOlWxgByyFGSfTxrVmrr8A3OaayeXry4Y
	QR2FNrIyz2OMyGhP/yDMAKso6Makhd+Y823oGjRa5sii0LyCF4P0K5VsM0sHabl8VW8UXuwh3e2
	5Y+CUG4GGd/BzpT8nAmc5kVlHWUoAZ0ZaWq51C6NkbuhKs5uw8/68O6B74wb3949v
X-Received: by 2002:a05:620a:448e:b0:949:7774:9824 with SMTP id
 af79cd13be357-949ba8481dbmr6057222885a.9.1796073826585;
        Mon, 30 Nov 2026 13:23:46 -0800 (PST)
X-Received: by 2002:a05:620a:448e:b0:949:7774:9824 with SMTP id
 af79cd13be357-949ba8481dbmr6057217485a.9.1796073826089;
        Mon, 30 Nov 2026 13:23:46 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:45 -0800 (PST)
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
Subject: [PATCH v3 20/24] ASoC: qcom: x1e80100: carry WSA VI feedback on the
 WSA Playback BE link
Date: Mon, 30 Nov 2026 21:22:54 +0000
Message-ID: <20261130212258.7376-21-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0de963 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: CtXky4YwfF_Fr57nQi_HBYxHsswpOh9O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4TTb5ctW7Mbo
 qPapIsdtAUmMdi0phKWM6gfYZ0YcqNV4xUD+guwjzwUjMebkg88ayL8MZcnmu+PtOyihsue4z8k
 SVk8mr7ZR6EnVxyAbihwznFK4WSCLn4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1w2E9OGVNo0u
 RJupLvp8qblqKkxluQeuDHxCY7/Td4Q6DD404uLHl7Lvnfe+swyl6WDo1byNmo1u1X6Fytc1WoY
 cpJ5BaBaEHBcOIqSlw6h9g79c1xhirUSxV/L6USdyjpq6zvPz+zQAovOdDJk1w5iqN0g++x70xg
 2nz0IDnUd3jZY4ab7jJ4ZTf0zZLgIHXsRK1Wotj0oq0KSRI5XhzNoIY3YMG7JINSlV5FA15sIy+
 PNNFFKRY52PgRCbwei6GQAlkfOOiRv9/j4nmUamAWfR7so5FpSZVDaVFYwSBRwnNp9QWGnUCVaa
 4f/4o0Fq9iu35Lq+/y2+Ai0D8sfSLQce8ta+KrfHwPO9dxhh1ZkL9hak3OlPBwef5Si5mApzXD2
 l4wwXkb9yi7I/Mvx7NXLWfSXcwPkc1L7d2D7/541LY/cDPbQnMvbdu6MAsjUtbKq5O8CHGEqR1r
 uLexlkdxEsKbk2jdYyQ==
X-Proofpoint-ORIG-GUID: CtXky4YwfF_Fr57nQi_HBYxHsswpOh9O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: BCHFZ4KTSZVUPKX3WSAX62URW3ML2KJH
X-Message-ID-Hash: BCHFZ4KTSZVUPKX3WSAX62URW3ML2KJH
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:34:53 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/BCHFZ4KTSZVUPKX3WSAX62URW3ML2KJH/>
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

