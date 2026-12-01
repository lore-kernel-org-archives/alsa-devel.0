Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F92606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=MRfLb4yw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LcekWXuE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTizEmJf
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 48F40605FA;
	Wed,  2 Dec 2026 11:57:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 48F40605FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209052;
	bh=UV7miRm0cQ7Ca5lmuvZwM+B6Qm3HUwsuVmQZfzCwWlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=MRfLb4ywJ/xT5qu3d9xLoZhwFlC+AljgpSBGPi+ndylnxxHyVv9YA4DpM5fKGn5s9
	 aQokbEAoL7iltHKF2A7s+4F7WjSvriJhtvWfXqpJyokQhnyxR4Y470RFLOsZwLElCd
	 jhyryhhcMSOK8k3IBzGv9rIQybwzBAIPMzSOc2fM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 77760F89D1B; Wed,  2 Dec 2026 11:40:00 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id BF4D7F89D2D;
	Wed,  2 Dec 2026 11:39:59 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 10535F805F2; Tue,  1 Dec 2026 13:48:24 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129299;
	b=XVSoCbKPnKJeiQNy9pSJqGTXj0/ML8tBO9TwyHllmK1RigibtOxDPRVx0/Js2hr8n6bu
	 jkRKVJQve2FpqFKqaXprolkncU87upLd5TJQzwqAPPMx+0cWVy9EVV0gw/QCXNyP2EfXG
	 kkbg6jkfn/T2j4F9YNeWRtqxLpobz1xt5GU2yHhRwgZwq5eK+gtE+FkzUPTPQBlm5vD96
	 PNi/wmi2FiJKB/7I0ayWRE6nFwlG7IulBYIkA7irkdqFQl3/f3h+a8lT9pKIUv9sHWr+9
	 WaJKm6kKGLw3gXpxv5Vn3lOdruCM3A2A/XEXSaLcfwBBRTEALgw+xHyCrWUU7etiaSA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129299;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=UV7miRm0cQ7Ca5lmuvZwM+B6Qm3HUwsuVmQZfzCwWlo=;
	b=P8s75ngz4jXtuyQB7FUbxW5HBLyNita0FnjT/oODc24PEqVA96lgu+foRtQy4h7C8hGe
	 Oxxh9jYG3QGkqDUa/TOsXY4hwdEbd1HA2h7P2YQT9JDkebZdEgX4OYOkEbFJCWzF+Y9et
	 ZZkb1YGLMTy0K1jtLf2wSFzmYFMwyBiWsBgAtBKRxg68pau0tCynEhsdhiltiveGhR4E+
	 44gMWcYk8abTZIv0qF+UUpRnb7lG2LceVTfM1DrXZPbThG2WfiK00IP7D9SVW+Jyq9wmI
	 SJ8HfcsP/mdu/ERruL0H1ELBT7/KrDi4PTMVcExsXFaN02l4lHeAroN2YqtR2TpQkNw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=LcekWXuE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=GTizEmJf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 26E7AF80589
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 26E7AF80589
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=LcekWXuE;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=GTizEmJf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQa5M1379134
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Vj6W0qz0lVq
	cEFgFOyaDJXDvnQ++m4swtMz3IhnTtyc=; b=LcekWXuEvT1atzF3EiZvzcaUq8O
	cgv07ab8VYvGkTgZHThCLsuE9fA+vI7qIiIEF5MLL04G3xlmsmLtBX3YnCXbYuoD
	6+MLDH9jLSkyiSIJ3PKuYpULhF+gQd0A1dQn6rWe81k/umaDiJNJCN94Rd+LaEp6
	uJTkGVpGghm4ojfGnqqIwH51/PcOwTQ56dPNoWWElNUlJZPJ2ebuiCqXCLubYAzv
	qNduSXTq3oKYzM4o4cQF8586F8T/pimgpjE3mofbhIx9ujAnA0mKbr5NZyv/vTub
	7eY6kUqqa4wcgIPaTTpPajTfeiMm5U0u67nwe1IRHVUhmk6Hg5EgMv88JQA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94a37bdbae0so377542585a.0
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129295; x=1796734095;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vj6W0qz0lVqcEFgFOyaDJXDvnQ++m4swtMz3IhnTtyc=;
        b=GTizEmJfYSJhkoGRp017+vFkVZVwkm+rlo4RphyJzt0g8KsY6nHqOUii6Z3TD9dJQ0
         VjDeJzuMWOT/7T1RkP6dJv9ZnLHy/HmOls7HqP6V10Tqae6F3EYAjRMEpj2MRM3coz9n
         eENbjtcFObDitob7YvcBplI+rE3JQukWPwyq0NS+QvQL9UmcaQc1OctyPSbWL/IjtVvH
         kyVU1aQ+pGT0NsXFs9R/pqmRlFjm3z5AMVRjYSgOj0tuXhYh0gR4D6TDF/KvfCv8HWtn
         NFBf6TP/6wj0oycmC/qEyEJ7EEJZXm4hN9io4jcJYuWDPTBXBrG0V0UgQ7WOZF9fzvS6
         XbHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129295; x=1796734095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vj6W0qz0lVqcEFgFOyaDJXDvnQ++m4swtMz3IhnTtyc=;
        b=DkIAGb2hiNQAY8HsPW5q0X4sSwuX7s3HdjtkRKtF3LaTjBZtndL9Et4f3rOMWPyfNj
         esobOg+HFpazhuszsQBJIGwQAKkZYuVN+zwzUMr+oB+00M6MVA7qhScJ/a19y0JY7S/2
         /1BC8G4K3ouiltHzhxV6aVyGqWjFYdDcRiIBA68Oc4aaK0YfFS2kos5sWoZkMwqkuAk5
         Z4uEFRyO25cdNCkuCMFsO2R2wE6qilF5RukA0VcqumxanG5RDvu6ug9AdVpARaDGdYvn
         AEFZfooM7nE7vbbVQHjlbFxZCYPzsf7ZxeU3QcsVycKU+qEr68KLhhRsTI/Rm5mHvQxE
         ONKg==
X-Forwarded-Encrypted: i=1;
 AL+hErHSwQSU4i/BbPlOyZTC4YAQeZeNdDxJyDG5JuKM5OLBHYk9R17GAFCUfckJhkhlMFwUaV3RW5U2wopX@alsa-project.org
X-Gm-Message-State: APuU4Z916v39HNeef6V9L+mJ9gdF+a5uhxqaF5zxXTjRXSYwHWVMvZp4
	Kq5KXNgn7ky9IeBPbNAL2O2gJder7LnZ2H3Yf0nHtpFAwPa5T5aKsTJanNiQNa9zrOllgBYfuPI
	aN5PWm6gWjZ3P3wkHIjsWIknif5rI68Jij4g8HdbZDrp5eNZsbGnrmjQWvPBmtAkRKw==
X-Gm-Gg: AZFdTZdh6M6SN9Q7dyjkCqxXjmt9I+M6iv3ngWvCOfXypaPK9OojPf1Lin4Kky6WDq5
	HL8FDeEps7SnhQv2Qgjc+h+gj/ud/ltxMb1UgvpfjK2YTcStf6Kd9I1ovC3QLZAycIwpOrzwSJ7
	FIhFTAssEmN4+59zj211nGH4LPGz4vejzQOuUIJaTNfDN7F9BF6bRHq+IqlXy+Qkycij6qslpG3
	h/M5zFlIEaw3Ub409bu0iEBL/ERH/43uJn9Xg2d+uFNRk25lDrgan5WwqfH1ndepGe93k/AtQrY
	hY08KYhgQ0vOGrhDNyJiQwJ7rll4F/LIq2mPRJ5uUau9zL3rECfA4cQiV7wbPo+NBGkgwGD4Ea+
	fcmEg/q/qVM91fOsMbfbRU0DouJ9rZDNPLcCWeK1zZJuU8/0vBeZECc93zRNXTcE2
X-Received: by 2002:a05:620a:45a4:b0:949:6775:470c with SMTP id
 af79cd13be357-949ba82332dmr6439126485a.9.1796129295132;
        Tue, 01 Dec 2026 04:48:15 -0800 (PST)
X-Received: by 2002:a05:620a:45a4:b0:949:6775:470c with SMTP id
 af79cd13be357-949ba82332dmr6439121485a.9.1796129294655;
        Tue, 01 Dec 2026 04:48:14 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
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
Subject: [PATCH v4 06/24] ASoC: codecs: wsa884x: add VI sense capture DAI
Date: Tue,  1 Dec 2026 12:47:35 +0000
Message-ID: <20261201124753.196748-7-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec210 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=mD6ITISG3cOiDhduhQgA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/tdg525mBRvX
 XHxe7+k6Ro5Z2toi+m4bWhX+JHybWFcEvzGJHE8vdWP0NbgHcQ/heWIP3ed2Fdi9qbUIXximKGE
 MJz1KrZniotYHN7UyuBgrF/XZqEqwGY=
X-Proofpoint-GUID: MNw3ekaLyDYoRbD8e3O8XQms6IGMmLQX
X-Proofpoint-ORIG-GUID: MNw3ekaLyDYoRbD8e3O8XQms6IGMmLQX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5wqq4XxD91Ov
 TGIVRExhL3k6u8TOlIAwxegk485N23nfXPRrb2E9Cqx830SxIJy6hKwexITpYiVFKM+NFpgVki+
 +6dsfBSvcpxJLrLXr7Q0yh1LGEylPYTR6A9nEP1lcDd9OHUl1G52iFLIpAicvz0p0T0fz6TuZqC
 xC3qfEDccj6XptuozUD6ckdoTBMNwN/vWg0kAyUcINBfJYc3I04j2UBZauOd2Im2AqoE6gdpeS2
 YzZvKko2UfgtcrJIaAoaguJgO5cPJ0NajJIZTobOBhlJyGZl6WW6OiQkeAwIFvcVmVM8XYjLBFY
 TujlhF4Vn8hPvHCFrcYGoBK93Ln9KyucOMyNFejpQwfxBOlhztPukMmupoWhC2XRx0x2q38UMLR
 ok4IlKpUciOLBITj46t5Ost3arpA/avZld9GNJ/+2RT+4rANa4prM2tXsWrPl2dcsApXlSny1pp
 d9iC86efs09jpoSOQjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 2IIQZJNB4ID6FPFN6M7P6RA7BUPBHMPW
X-Message-ID-Hash: 2IIQZJNB4ID6FPFN6M7P6RA7BUPBHMPW
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:20 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2IIQZJNB4ID6FPFN6M7P6RA7BUPBHMPW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI sense port carries the voltage and current sense data that DSP
speaker protection needs, but it is described as a sink port next to
the playback ports and has no DAI, so nothing can capture from it.

Make it a source port with its own capture DAI, ops and stream runtime,
and leave it out of the playback port list. sdw_get_slave_dpn_prop()
searches the sink port properties by count, so pack that array densely
now that VI sense is no longer in it.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa884x.c | 95 ++++++++++++++++++++++++++++++++------
 1 file changed, 80 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index f58ce92c46d4..91aa004d7137 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -732,8 +732,11 @@ struct wsa884x_priv {
 	struct regulator_bulk_data supplies[WSA884X_SUPPLIES_NUM];
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA884X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA884X_MAX_SWR_PORTS];
@@ -822,8 +825,8 @@ enum wsa884x_mode {
 static const struct soc_enum wsa884x_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa884x_dev_mode_text), wsa884x_dev_mode_text);
 
-static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
-	[WSA884X_PORT_DAC] = {
+static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS - 1] = {
+	{
 		.num = WSA884X_PORT_DAC + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -831,7 +834,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_COMP] = {
+	{
 		.num = WSA884X_PORT_COMP + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -839,7 +842,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_BOOST] = {
+	{
 		.num = WSA884X_PORT_BOOST + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -847,7 +850,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_PBR] = {
+	{
 		.num = WSA884X_PORT_PBR + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -855,22 +858,25 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_VISENSE] = {
-		.num = WSA884X_PORT_VISENSE + 1,
+	{
+		.num = WSA884X_PORT_CPS + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 2,
+		.max_ch = 1,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	},
-	[WSA884X_PORT_CPS] = {
-		.num = WSA884X_PORT_CPS + 1,
+	}
+};
+
+static struct sdw_dpn_prop wsa884x_src_dpn_prop[] = {
+	{
+		.num = WSA884X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 1,
+		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
@@ -892,6 +898,7 @@ static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
 	},
 	[WSA884X_PORT_VISENSE] = {
 		.num = WSA884X_PORT_VISENSE + 1,
+		/* V and I sense pair */
 		.ch_mask = 0x3,
 	},
 	[WSA884X_PORT_CPS] = {
@@ -1767,6 +1774,27 @@ static const struct snd_soc_component_driver wsa884x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa884x_audio_map),
 };
 
+static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
+		return 0;
+
+	wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
+	wsa884x->vi_sconfig.frame_rate = params_rate(params);
+	wsa884x->vi_sconfig.ch_count = 2;
+	wsa884x->vi_sconfig.bps = 1;
+	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
+				    &wsa884x->vi_port_config, 1,
+				    wsa884x->vi_sruntime);
+}
+
 static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1776,6 +1804,9 @@ static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa884x->active_ports = 0;
 	for (i = 0; i < WSA884X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA884X_PORT_VISENSE)
+			continue;
 		if (!wsa884x->port_enable[i])
 			continue;
 
@@ -1800,6 +1831,16 @@ static int wsa884x_hw_free(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int wsa884x_vi_hw_free(struct snd_pcm_substream *substream,
+			      struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	sdw_stream_remove_slave(wsa884x->slave, wsa884x->vi_sruntime);
+
+	return 0;
+}
+
 static int wsa884x_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 {
 	struct snd_soc_component *component = dai->component;
@@ -1829,11 +1870,20 @@ static int wsa884x_set_stream(struct snd_soc_dai *dai,
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
 
-	wsa884x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa884x->vi_sruntime = stream;
+	else
+		wsa884x->sruntime = stream;
 
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa884x_vi_dai_ops = {
+	.hw_params = wsa884x_vi_hw_params,
+	.hw_free = wsa884x_vi_hw_free,
+	.set_stream = wsa884x_set_stream,
+};
+
 static const struct snd_soc_dai_ops wsa884x_dai_ops = {
 	.hw_params = wsa884x_hw_params,
 	.hw_free = wsa884x_hw_free,
@@ -1856,6 +1906,19 @@ static struct snd_soc_dai_driver wsa884x_dais[] = {
 		},
 		.ops = &wsa884x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA884X_RATES | WSA884X_FRAC_RATES,
+			.formats = WSA884X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 384000,
+			.channels_min = 1,
+			.channels_max = 2,
+		},
+		.ops = &wsa884x_vi_dai_ops,
+	},
 };
 
 static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
@@ -2091,9 +2154,11 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 					WSA884X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0) & ~BIT(WSA884X_PORT_VISENSE);
+	pdev->prop.source_ports = BIT(WSA884X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa884x_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa884x_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa884x_reset_deassert(wsa884x);
-- 
2.53.0

