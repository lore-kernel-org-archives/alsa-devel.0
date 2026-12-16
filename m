Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EE4606A331
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=MxbpX1Ur;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B3QHeiVO
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 75A9560210;
	Wed, 16 Dec 2026 18:12:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 75A9560210
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441179;
	bh=3T7HtLwUUFCYw7lV03ThY8vy4T8kXiDQOtLgH3lx5K4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=MxbpX1UruXBkpPS/XPjfJxzpDsCnyrooRXNWQ8MzmRNGH6RIOBJWJBzY3pplr+wlc
	 zWMkALHynmW1GqISwLd+JfmP4XimWwpe0DfKTxJE2JbP7Ixh8epKmJ/27f+eQqL9Y1
	 kVQiAquVJLwyjJqJLrjcwfDkkLab7sj56qpR17j0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 13671F89630; Wed, 16 Dec 2026 18:04:39 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2F9F4F89941;
	Wed, 16 Dec 2026 18:04:39 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 95680F8047D; Wed, 16 Dec 2026 09:04:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408266;
	b=ZS0H9FcR4cqSNpCTmnXlYUWvkSjkQ+dKpinzdHFAOohtU1ClGopiwj767lWRD47uwOVv
	 tG1eBTzP667GFOrzT9YcbLNRyrzXBBh0cDU5H8a9yKNP8MTjO4OI0COQ9Ac7iezGU2d8S
	 4rlGOHRqYnS7vdghvm2CipiuxqOi8Ze5K35kxeQzYrw+gWnBFeVf6wEr8c7m3XyHufwa3
	 pg5UMedWgsdAfpEOYFOHogHJ3svbWZExSmIIHqNm7/neAB6xgjZAT+9CpgiEasBHUzvdG
	 m+XbIbMPHXeT5v/q/YfKuXo8TXho8I6iSX0DD3YUmhbdrj2InYlvTiejYLg71/gd7TQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408266;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=3T7HtLwUUFCYw7lV03ThY8vy4T8kXiDQOtLgH3lx5K4=;
	b=rCou3sOddRLG1t+9/Iv6phbUlTPBQa4shVtp2Q8lt30mBzQSDFoOSh/Iaw1mCpU4ffpV
	 hZnJ0xqsXpz1kvHMGg48UU3h6ga/FnBOlTU21lBdDDK8+qcKFYDO3Q1XhKZWOb8keQ17H
	 HX6gHh1EuhPBvjFPBetOBVck52q2Et4hzo+NPEe5HAmZiT1MPqFJSqG1HFRudVU7QXLpA
	 kgnm27stIv0jgrVNc7VIFK7AfFsL4sJVnkQ6rXE2QUy6Gp6RjK+4/hM826vdjxhnZTMXt
	 /X18vlP/1Y7fXzJajg4zAAjQ8yLe5vRMGFhnx+rULhta6joaZW1cUjAjrGO5PoiU7bA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=B3QHeiVO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 951C7F8069E
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 951C7F8069E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=B3QHeiVO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7pQKZ056176
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=j2xaxioiWjMWmGEekMMEPmBNOyy
	ifWGNjUTX4JP3uS1PXshp2mDcYlq2Q665weYy8sGOplz4mSCPVdPp1h92vi0/vVD
	uTvn0XuGx1kr5UQrn5f/YcOYdX2FLliWjuFLBDUWQQ9paaKVKPQTM/wS4Zb73fgI
	4D3kcanD1dlCWJe4085tk9BWNmFy1/UY0sl/zG7IGerYMSC2Fba6tLB2tZTDzoSw
	qQXQGawXTsgFCnsIPH8tqifEpV07kmZ2svFjUujyUCkADgltaStBftGcgJdpGxzT
	12Bv5oMfJP+gPz/Ybv4JtO50dtQZvnnKXMldBPyTHeOCWKSMwSRnsJVKqmA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5agbk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:22 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id
 71dfb90a1353d-5f03a63cf46so447874e0c.3
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408262; x=1798013062;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=B3QHeiVOeTwikAfcC4+YVeQJ35+SOrrnJyYPyB1ZJEXsY+fUPiUNgJfbRzEJ7etrXO
         6QzfN/yPKCp7CYkiPh4Buqv96MLTQ7OsXVYcLJyNE4v93DHfADOB3bkVzXIl8zyBH50O
         ufLCRmZ0RLwPLHx13A/H0j4gYOZImORJpQzryHZbh6lstCV3rxVP1iwPnhKKznW9wEtU
         FCbo2wuhKhsNA7VedNgdRjJQyTqgsVJyiNc0AFyS6OxrhuwqZxh9rhoyktSOFJQ0F/+Q
         un84Q22QcRbkIEIW5/F240B7ADgpP7FAxiSJsrfL2zHlRh4sVBrs981uMVdO7BNRPXIY
         quyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408262; x=1798013062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=h/nL8SN66hdHBOhQl/RXLLVQnCMDSL3o+kqkPAWohS8OtU9bW9FxxJQWeGSf4Icp9m
         azoSD4EjkKrl5SkjmgfO/ZC1scLAXl3wdx3mLujp9SAKvC8rFlKMXGYtOowyfPNGJuxW
         IDTxsLjTf8PPn9h/3OBSXjEXH6uENj1GMc5yPFfsXJKfBqUjck7mDYx87kwdxw7/7qTb
         hOGIQXk5OKQQqdvkOnPUi4rJ5pF+8MyIMJt5+YuzydD2usSWe1ZpsaUoqzRkoOtLKPiD
         ZlT4xEgB7+sqWZ8TLIYHmKru64FF+pumQymZtP5CFnY3ij9K5pqNTzoh/CGIZ8s2uNrp
         VRsA==
X-Forwarded-Encrypted: i=1;
 AL+hErHU5TB7PEVG1MPHs618GDWwUlTX+3/aGQR5t0ShwuUazxSifYruaR4K/qCEU8kZ0V6rYUgY2Jzjjlxw@alsa-project.org
X-Gm-Message-State: AB4q+uHHOMzHQpukL6WWN2beUTiiapEf7qxSKiWaRkV82YzjiBPdAlhL
	Tcd/CW4r+9QBZh5c+nYoaTgp/7yUijKx8ccrpOVIByzSc0nR0A+BiEN+JAcbj5wbnoSYBhOfnxh
	P/GJQ8jvEBQ4tr3qdxcogNYH9klb6A1LvETfEiKnqZpphfqvWxRe9GTivrj3zPzXvWQ==
X-Gm-Gg: AZFdTZe8UhNhm5Dhj4hvLPo4Okv3ta2L06s7jPJA+Z5EkRmCX7eYYWtJbvxk9d4kj+j
	SLQ0XD022FdVDzZccpp7tWVCiSjL3R18OH1ZUiG+rdpyIXGC4zLbRkNpJl9ivOgl2kIc3+h9MVv
	0ySQKYom0uBu4ieWObqB8j1TJx28SncmhXovIpXQESoxgxHVeXatvSYEaABQdZoVokOg2fQq3Al
	/Ak1D7wJU/kISs5rIHWmoVUpW+S2Gw1ReaXBIvynYqJarWy0jmYlZxtlE1X2zNywkztFc4wj3He
	L/Ue3EHpSVn/+SzdegkfGr8XQJLGDn7FtDw66OAwjsrFIuwGAyKgnbBZ/xEOwfuC6M/0lsVn5YK
	bOoePq0nF0CoLnkGF0TLPE7qK01/4D7WeFkaSBN1AcTXjNXRlXR2Os6hlD7FFazbB1C4D0gaHZm
	0=
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id
 ada2fe7eead31-7dbd2521ca5mr521716137.10.1797408261754;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id
 ada2fe7eead31-7dbd2521ca5mr521708137.10.1797408261286;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:20 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 25/25] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
Date: Wed, 16 Dec 2026 08:03:23 +0000
Message-ID: <20261216080323.19893-26-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXz4NKd5rfeN+3
 jJQCKYfy5QrD0lE0e8cPwixdQTB9YFS7fUglqYhdM8Ef9YwGvQ2GIhMDsv56y+cvYZKlV60a823
 F3JZOKLbCfggx+pzF3l8qCEfa/lEEUE=
X-Proofpoint-GUID: W0agvLfRmV7mIadw-VQwqcEJVDCjMyzo
X-Proofpoint-ORIG-GUID: W0agvLfRmV7mIadw-VQwqcEJVDCjMyzo
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b224606 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXw5RZUw2dB4gm
 jhhEy5vPzhiA2CxzO30/HfCcQiZvdtHI+ZVds4xmFcEyrbDbFf9tZntzmnvqTyUBw5wC/nzDqIh
 3bJHppyVHCZ/dAHM4YeiYUp1csmcbjbmi+1ZlO7x+8k0YGc7mJmY27uKHNWiTZmYqOaSs/NM668
 gZZ02/b4olPnZawLy7Io1/3XLslWydVWBgJ88VagySgsJnlJHiI0MQkYXbfgCZth63LvuGkj+2H
 EENmo0effnUQWllyN4V5FBJ4Z4IQEjWnhg9uhttV5+QHQKHQhZh0bd9cjHuqzQcK5mwvsoyZxsP
 jtnt4IKc/xjN/K/NMdFLKEX5XRx40V05cu3IKyYCwTmQhnu+h6gPwwJImG8YpmWHY1Gl5cdiLfr
 0LWG07SYdxbGDZKm+Xb8fezFofgwnRTn4h2DUK0Yt9ECXILSY3XMvZ7CFcNy6dtIEhujsz1gyMz
 R1xzZ2/RhaCFnlzDCMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: LMDOV62XDSS7MGUNM6C242K6M7FBRSY6
X-Message-ID-Hash: LMDOV62XDSS7MGUNM6C242K6M7FBRSY6
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:58 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LMDOV62XDSS7MGUNM6C242K6M7FBRSY6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The VI sense master ports (10 and 11) are picked up from the VISENSE
slot of the per-speaker qcom,port-mapping, which differs from the
mahua-t14s Gen 7 layout (12/13).

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..2242bbe59d94 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -478,7 +478,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1344,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1356,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
-- 
2.53.0

