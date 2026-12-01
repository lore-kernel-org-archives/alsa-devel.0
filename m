Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C26606A322
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=n/XK5EVv;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGJcqro5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SBk4tP9W
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4656E606B3;
	Wed,  2 Dec 2026 11:59:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4656E606B3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209197;
	bh=/yLNOMw0TdW6Y0q2z8gFchHiaRt4DQ5HbIJVn91KOeY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=n/XK5EVvFyGz7914JyHsyce1ofIEDWFP4s6NkU7XIupk7M5hXvHinu8H6ytdltSSN
	 wwHvzQRf4/5j+UClXLUrM08yrTbanCAMVnacb4KuQNVihlS6EBOxqmVDv06ag9rKMH
	 n5ipooeD2QIJEdYYQCtdXjksolDzK5qCyipdDOXY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 47D70F89DF5; Wed,  2 Dec 2026 11:40:46 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4282CF897EC;
	Wed,  2 Dec 2026 11:40:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8D2EEF805B2; Tue,  1 Dec 2026 13:48:47 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796129314;
	b=dpidvmyFjtDlWserN1XK+WnBc7eGfq01YkwkNoN14iM0+kQUFiJfI4mk8Lt3i4H8enEY
	 Z2J4wX7ess4Bbgkg+Ch3nyX5eke6bCFODCqQhleU5idYcOP/TNGsloO1fTro5z4+Jg1eT
	 UbeQQbWqgUoIJ/ldBKosM2kZ0c6QpIKUh3YoYZi0HkLy1WYd5A30HNiJaSyLpi4P0Nbry
	 iZQrH7kGXC4qH9qRlP08aNCjaTRC9EgF+RcoI/NiYoBs/9Fmtwue+nBAdXR0hZ+FKYgZ3
	 V+0WPF561vHjcaKfa3guIm3gpiFEwR1Aibdf6Mq2KUBSzV6TtrEwibzhV5ou16WeLRw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796129314;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=/yLNOMw0TdW6Y0q2z8gFchHiaRt4DQ5HbIJVn91KOeY=;
	b=UKDwfnBFDgRMgfwBDvWETLq8c9KHosr8KkTq2cf00v6vpUK14PYwMN0M4KAjy0ZaiVIR
	 dXGfGatO2v1cvjSMqmzOi3P3yPAr0dPJLAA+3lZuTl7cBT2dpBXwqIeWeMqfwJOR3MkcG
	 WNBTSgITejXcmTsOPTLp8DeR61tnXhRBCBFaZZUdtIR3PHyu2ipiKsh5TanwBPzjdm3i+
	 0Hrv1yMkkEtBL7OoMIFRuF5OvGFZTDbEtVwQS6w2XOayZ7RTG4CKpowS8PeFdlvyfqvf1
	 e6cft1ZLfRhsKa4ihAiIukqeZIMaS6q4ztV0dkXtgDluDqNwsjjHki35PlcPMaCeh+g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=EGJcqro5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=SBk4tP9W;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 73B08F805B2
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:48:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 73B08F805B2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=EGJcqro5;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=SBk4tP9W
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQ8MO3856899
	for <alsa-devel@alsa-project.org>; Tue, 1 Dec 2026 12:48:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QwUOiNs7yLe
	HGaqrTVWxGp4yINu76FhTSOHEzS1iazs=; b=EGJcqro5iFZm0LXv7sD0WNqbm8O
	omg5YRxknNSRvbqJoy3nV8pWx9UmGt8/0qYSBe/WWclkLC3SZkHxffMqJaaVHl7G
	9M7bqHfdWVbj8tfnG3nZxwS3ihi87WEgB5Wi2gsXbvKlhHe+C1DFM4cDIT7LpMhO
	ve0NkQq5v59HdQetN3hHyITI/gKF59uLtjevXjozd8hFWqMujOwsUOHQ1rmnxFoq
	AA4DhLCnyQ1nfhJuu1DHKQLOE1uHSPCtawjwNN42Fu5jqzF+0zjk2bRfXQF1Txtz
	qkHYfcX36n9DE3GN7HUiKrEJalcfTfYvKNFzqt3eX3TmjgNiQnCTKx8xFtQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14m1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:48:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94960131b4eso1148831485a.3
        for <alsa-devel@alsa-project.org>;
 Tue, 01 Dec 2026 04:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129310; x=1796734110;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=SBk4tP9WPMGjRV2kzN5r5Vho/l1oFlWy/MpXG8LB11Cjwz/bL1vQ4nIpBUOQW9iuyN
         1SDuQqoYAnrTxaElhxZycdiAKrrPZVjtdt5JudgGqm9AqEoPWEflhurInxxC6cS2SdPt
         RXbUcmaJU2giCXSJNbkBI2BbYPE0K+NltWD47qQKMfhvxSeBTDBPFNguutQFYF6dJ6uW
         Pih2yyLT/m+EiG/Ev922sNq8tGremyhgl86tapmNUMdmyLTcc5foW2093jnBpn1ve58t
         jQIRKP/OFYMgj1iqUzNz8nyeMbt/1BrURQSrjH/0hQ3rArcOE1nRiV5fPkbMmZtbiDkh
         OpWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129310; x=1796734110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=B0N+qTMC+TPCTKiW+6IDIiRyVLmKJm/JWnIT/Bc39ggoRLPZ3//uHpkfgcwYYJDZbM
         VQpu1LBqtPdtqmIZe7hwcJ2ww38aHsJ3Kj066PG11pq5Gn26iL/ZrU/9Y9R9IY/OHL+N
         GWiwYcMYR+XLhnEwzvjAeVRjmgGbo7eEAe3PsyUkpPiNlsGHbbA4XmTpx2SAzPnwigAd
         kmff241hidojWXC++Z40e98qPh3JMf8P1+AUMswxgolBqaL8TOyHA2yjYMFYxMD8IjGo
         xLL7RCs54lF9Y4lH//lrUkdUuWCIBSLrwVFsl5Z7Ml5246mNL4VsBqDrValZ2Fk2J5fP
         tt/g==
X-Forwarded-Encrypted: i=1;
 AL+hErEOs8b7Xs2Czv8xSHgD0Q6NhlqhdK5+focPBHNlardVUa1SRlKrCpx+NyoVWUr1BuGOdxymNN8IOaG4@alsa-project.org
X-Gm-Message-State: APuU4Z9WBZEaTgsK6SBDjfMnsN6n9RfKaP9lGTcsYsOFujMz+UVJiBtj
	attQLUQjqdMGK3tY7eB11SEHorXAfsEiNHlxdKOTF/Y9WYxIS779csfsJVCgIPPYysQV+NsBKtm
	nYZjS/EVuxPXiVs9MDnSkphMMz1xQBu4pACFvzoRQhOMVsQBkSV3WhabWdJn0s99ruA==
X-Gm-Gg: AZFdTZfA55PoVXlmPKzeVhPZpcY25CfvNqo/ae+HqLDvWOjzi+/9ulIdpjXilflgv5e
	g/H+h/T30I05VhuNBktcHRiekHDZjjF0TQKfzj0dcUFPU9qVXdB0XRJD6vyaM+vWZjDJtcxhq8P
	i5cwI7Oqvhq6KnamN4I3FMJpP0cv86KU+48/MK1BGz9M/V7SFDVgk9xFnTPn2za6FyvKssUmPND
	wyHDmGTOUaeON98d/MZRTrYOO3N5xQYODWrdf/eAZM3hwxg/Nsl+PpXiAbyoLNGH6VyplzmMO+w
	wXVWf3zLRONf57CLWIx5St3a4/zc9ug1j3gOdmh/LC2AbU8aMD21qdiisU6Iy9KHxjQgRTer4+F
	NIGKBw9AGxHZyM8sIO0hjGg1y9YVplw6lNj7dkXpfQI89ocplsI17lkLocdwH+w0o
X-Received: by 2002:a05:620a:649a:b0:949:752d:31e6 with SMTP id
 af79cd13be357-949bac8557bmr6092026285a.79.1796129310313;
        Tue, 01 Dec 2026 04:48:30 -0800 (PST)
X-Received: by 2002:a05:620a:649a:b0:949:752d:31e6 with SMTP id
 af79cd13be357-949bac8557bmr6092021385a.79.1796129309826;
        Tue, 01 Dec 2026 04:48:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:29 -0800 (PST)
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
Subject: [PATCH v4 16/24] ASoC: qcom: audioreach: add speaker protection mixer
 controls
Date: Tue,  1 Dec 2026 12:47:45 +0000
Message-ID: <20261201124753.196748-17-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: zx6zFLHk0mc1WNscMDMvslq-Hx29Q4Hv
X-Proofpoint-GUID: zx6zFLHk0mc1WNscMDMvslq-Hx29Q4Hv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5m10EvjKx+cE
 aeb6gkMLM2Sfoy1heDxVYGiUVJg+MigAgVU7i3JZIt8MbvwPh17DQu4DLPSsQ7bjcCuu5sjFvEL
 qdyl8OyWcZkfqcz9BmSxIFoXycjMTx3rbSmDh00/1nfAT8Mi7j55W1vLxQVcs712LYBipul8IvR
 SL841Rao/Cv8rrmebWcpvAmPmnmW7Fnoc+xVG6RcIy+0YQxUXKij58RyLtOy/BY+/GyKGjg5w2v
 U1El3TbwHlKYL4dt+p3gSdIcpnsuHYhb8aWV5Xm7y4fgVAd6fqoEJ99Gpkar48eUAnZIwgF+grj
 EBcE5co7msanScgJyH6liJpXeGMIhmsLBrBwA3vyncvbs2uZMY77zYLm3KhR92j3ZdMsx+5uFJU
 pVNCo4wiDxDJUQkm2+CL74C5ucFy3lSys2rDYTiifVAl5md9Llls893E6+uUN+JthQKbYcBSTcu
 /W2rDXlp8T96+mk8aYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX9S0d0iLYW5Yl
 /0YoUNT8BXqE231HGuexWk4O+m3T/RYqReCQ3+69DvBgZgWWpeUY5eQe4IAxwFHPg+Ntt5bJPpR
 jIGPU0NZEDrIWe6o17WYj7pVIhy+JTU=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec21f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=U_FWf4IRJOzsE_kR7ycA:9 a=PEH46H7Ffwr30OY-TuGO:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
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
Message-ID-Hash: KG24MFPMYB3TOCZKHPCYK5NW3Z4SRGN3
X-Message-ID-Hash: KG24MFPMYB3TOCZKHPCYK5NW3Z4SRGN3
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:26 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/KG24MFPMYB3TOCZKHPCYK5NW3Z4SRGN3/>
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
index 5dd7f2c51d5c..f9a3e9cf4119 100644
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
+ * "Speaker Protection Operation Mode" is read-only status. Enter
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

