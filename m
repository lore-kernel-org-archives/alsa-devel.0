Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21313606A322
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=W8GII5dh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rmo4tdQv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=POSnX5Wq
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 78049602FA;
	Fri,  4 Dec 2026 20:43:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 78049602FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413427;
	bh=hlMB1PvDHReWvQ+4UPszcLonVhAqXx6OArRikCym0DM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=W8GII5dhrZ+YeojktQiEQLMJ19uinPuaXQYskjRUGUuL7QO61Qjuy9Fl5oSyTahgz
	 xbBY+iCePUP+88yGbXQIkLshpZBQdVkx3uiXMbO9rbp5HKs4W3/tkggFN0vyIE2VMn
	 y6EtphnildVV4eN2xzGqMts7mcMdTTUbl4WAeISQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F0530F80806; Fri,  4 Dec 2026 20:41:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D72E3F807D0;
	Fri,  4 Dec 2026 20:41:05 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4483DF805AA; Fri,  4 Dec 2026 12:31:35 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796383890;
	b=n2B2gFyPjZ6AZ9/wFxbWBKs2KAfsoPBOoz7oTa5+cQZJrZE9KwCqbiLLhsUZhKacMZHn
	 p4BmEwLMW3klN0YulK23gyrR9nO47+tBbLt+8TclWEMuwTDT2LCz6gFWnnkE94zwfgaPT
	 HcXrE1pc8GYVwQEHbkICur4RCuMNEr66JyE/mSMszpWIE0qI2uyFnAi2QWQTQRNItl0U7
	 wVgUCnBgF14i9xCaM+BJ74VAkLDoTpYLWPjmPmflalfVnK1mZlQh2DGxF0Xgzb9mKrMHx
	 Foulk1gs2GIuIv3kPjwP+JOYNGz4UrqBuxuwlBulHFjbi+1e+2WKQ2+C7P0pXyO49ag==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796383890;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=hlMB1PvDHReWvQ+4UPszcLonVhAqXx6OArRikCym0DM=;
	b=M+ca49a3GgCEVJGdIpzFvk8uUuOHUEtLQFgKJ9/UXzUsxKlPDxlBIy2XPSiioI5JcXTi
	 0oG49Yu9pyVlG2Rof8V1QqzyCnzbR/hzVayvTrQUzjICkWIMWGHFPqWS9JZb4LPf6aaIs
	 KB4Yusxnp7c76DD19nUV6FeD1lvS+CPRXeaVOW92S5fk/EGMZSgCeuxq0+RvJPYC84Cuc
	 Jcw+H6do8GXPi9EiUup4A3DVNH+9kzFKOvq9YSxHzeF4ovb6CPfFgxDkeQtgPUM2VNlBO
	 hPY8SxYiFnC/oCU0j/ljZmF+pEQ2Q2PPossufTvtE+KiwCRTly6zJ2I4jbDjZ6GWH/Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Rmo4tdQv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=POSnX5Wq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D5AACF80580
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 12:31:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D5AACF80580
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=Rmo4tdQv;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=POSnX5Wq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIhPX3558442
	for <alsa-devel@alsa-project.org>; Fri, 4 Dec 2026 11:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=n0t7CxBoJ77
	k9cqNBBmHcghuNOetm/tI6Mym0VQjPo0=; b=Rmo4tdQvvGEwt+sij6IelwKIm0N
	djteIfYgBCvifUsF7k05kmMnBdtVCX7VinN7tYlEbuJ1CMoNok/ozsRA1Nx9z5k3
	IeAWw+Kssj+jMMh4BpRpgHtDQJPG2YqUA/pmLR4rSG3PIaK6O8zQfjbmfWfOcp26
	L6wPWUmZbXCVJh6gnbNK1XDVSZ2+vQR7u67JsZgY9agIW0+a3Ccvp24uHuKyh7bZ
	Kt0cXIOE+5nENN5efdlNURYfib24/2NW3LLFFOuWG+EtPm80ccWgO/31zyasDxfG
	ST6dxR9Fr4vCPOyIgYIejGPpNnks0rizwn9m8OBX2xYTmVoLqZwmi2QIkJw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s14b3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Fri, 04 Dec 2026 11:31:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93909014c85so121372185a.0
        for <alsa-devel@alsa-project.org>;
 Fri, 04 Dec 2026 03:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383887; x=1796988687;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0t7CxBoJ77k9cqNBBmHcghuNOetm/tI6Mym0VQjPo0=;
        b=POSnX5WqENAoiHDpFCxq4tSUREZ2omLprApWISDe2Qm73TQIbjZDhRIWjCsgvc7jbI
         4F5YjLmlHj9pAUrz9V0tw8nLx5qlX96y/6B3R4O0+jxwxPv+cMgM60IwnorOSSznT3Ld
         Vtrte1m8neW3coRogwNWUz1rU4uyua+Ds9qJAib76yjkjdDl3WRa+mtKcbahuAnHgMbw
         gPbK2CZWVC63D79lUY7yj+9pO6CwfH1wvwHdPpAh9vZT6P1b0AOCkzwlOal/oIzxBZrr
         j9MsgQysNsU3KvC6jsYcGJIvs7REyLtcoE/4LMuhw9Mumafx9rqFxQpOsBs/1SJ4S4WB
         sEgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383887; x=1796988687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0t7CxBoJ77k9cqNBBmHcghuNOetm/tI6Mym0VQjPo0=;
        b=FR6RsodcupQAEANIpVn9Pux/vyBbhpXD0zEDK+C/+bouMbf09Yc4h//YbWcUezLwXv
         ZOzO+u0B2zjLEtGTKMkjyll73Pv4eXG4INEkaDD+5nmwwaEigwoSf/T/4xjBH6oK/+Cy
         3zkKnPOG2t7VvSYjmmTO+bFkWfE3xqNqgJOOhufw/076OHlRaSC6gD0SeUdtxOpBCiid
         IX1nSwpSJeDgzQL3B1kBlfCUeOY4309pSTVLUliYO/6Ie12jKtWODnfVBvVwGqJVa/G5
         vxFksOYds+tLke9cOEeDdnjhkokxWqil5Ou2puaS8+9v1t3EpqtI/leYDgx8qHItT39j
         NXhA==
X-Forwarded-Encrypted: i=1;
 AL+hErGV20MFdUE8jrmbjw6xlPi+VmQr3m2VtQcGM0G0poQz0Qd8i1mCpEpgCshYFDvt9Lj6BuCBr9ZYWzw9@alsa-project.org
X-Gm-Message-State: APuU4Z+TycMMzCIEs03aDcPWZTMO1XCnq/w0OWCJ70e7olk/lhVqkeh/
	WEPQ8rvIXZT8N0FscVNGxasdZ069C8E+9NsNjAbOrxTTLK52iF3XgNl6AsMLTFs/PVICFlwV7RZ
	3oagt/n/v1DKX2HZ2kkiW2CoeQ26j5kGWAxEmXDTIi3UeKZcJCQNHT62PAXx+D2VgBw==
X-Gm-Gg: AZFdTZeWEhrh07ZAeemrtP9SxJjXp9hNJQ09lXVU1M+CjJxCrkB5uk5ETibsxhRIVRh
	AMf3SHEZZZaBGKSPwkTDgik+dYM/UE4zMzUJ5GZPcOqXTrMbgphpiXVY3QbK0HyC+/+tNnqbgZv
	0Qyc87ooR7L13lF6JjLjtwXqCuDTFq4ZUk8HviyiyJwuEPfSjSWp1SAMqgcPzhFogRn5DIB9L+V
	FC6+1KkTcK4p9Ag/fmzlsAsGgVgAtoKEdnhz+fhPjiUtG6eapDEBK3ji6bno//sy6Xj0rZP1OkN
	O3W4upuIjo9/aB9n0OD3smtR7po9r0bjMUb/4/E7HhNUVBJGbRRgKqlALFXnV/YSpmiGOeQkW4G
	AQRbu3d2W2Wy7C7lAqRg9Sgsqc+42/RW2DSPdazCmgRcXk1ANTRQtBlnHVAYnSQ3J
X-Received: by 2002:a05:620a:132c:b0:949:7710:37ef with SMTP id
 af79cd13be357-94a82e10197mr224049185a.61.1796383886086;
        Fri, 04 Dec 2026 03:31:26 -0800 (PST)
X-Received: by 2002:a05:620a:132c:b0:949:7710:37ef with SMTP id
 af79cd13be357-94a82e10197mr224039885a.61.1796383885211;
        Fri, 04 Dec 2026 03:31:25 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:24 -0800 (PST)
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
Subject: [PATCH v5 02/24] ASoC: soc-pcm: add multi_direction_codecs link flag
Date: Fri,  4 Dec 2026 11:30:38 +0000
Message-ID: <20261204113101.1141644-3-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXwqxYRVeM31fh
 TJQsvkyBv2bs6A17/FXACrYXXed9BRsQXRBw5m372IvSIGa4VAvm8TzOPUO9Dy0dw4+FBF/FOyj
 vgZUN/F3tFmEFPen/8nGOzyFKegu42tX4UPQe5jXegzoZCAuKUl4UQK2JvPTrGh6DWCn/xxkE0S
 N8MtwjSohhgc6Ctnn9tIAjQ6gjJLFJemf3k4sxme5ahd6xE6nSoKcryfYexXAQOMk0gif95Pc4b
 3hyeCjO7xzsb3BdrStpD04t6SowruRs+d1LRUlNrQn3Uaa3yTiHURfk5AIzBhUUcFNf8GHdOPx1
 T45ub8jSa91mgDXtdaBtXobjHstF+ZPGsvNwslGsM54d0UzLPXa2eeOOzJdJO8uXVcNgRd78iej
 0mWwwzAZmByuYlLMgNoHipj8foUhO02B5kMaCSPWNWa1+WooqoF/WeJ2zfmksooRtvHxBJLFIAr
 QSRotrHHAXVtzRSO06Q==
X-Proofpoint-ORIG-GUID: 9RmIYJv7cX_XZ7P-85Y61I8ei684FRpi
X-Proofpoint-GUID: 9RmIYJv7cX_XZ7P-85Y61I8ei684FRpi
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a48f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=ydLYoo5a1XT2-liKb_8A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6bsRyag+M+Iw
 yqub/KBT7l5CyJ1PEVZHcpmpw7lCD0FUN2hXZ80L6xvVLDfpFkAajTmrX/rJqfXEMrIgozz973i
 ideBOZXlO/U8bF7iHWfSgzREjgoGTZs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 7HHJVTDCOWKL7I2LU7PD7IF4P3ODHOOK
X-Message-ID-Hash: 7HHJVTDCOWKL7I2LU7PD7IF4P3ODHOOK
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:14 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7HHJVTDCOWKL7I2LU7PD7IF4P3ODHOOK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Speaker protection needs the amplifiers' V/I sense capture running
whenever the speakers play. Putting the capture codec DAIs on the
playback BE link ties the two together, but the core skips codec DAIs
whose direction does not match the substream.

Add a multi_direction_codecs link flag. When set, the core also calls
.hw_params and .hw_free on codec DAIs of the other direction, with the
substream direction switched to theirs for the call under pcm_mutex,
and sends the matching stream events so their widgets power up and
down. An optional multi_direction_params_fixup callback lets the
machine driver set the parameters for those DAIs. Links without the
flag are unchanged.

There is no capture CPU DAI on such a link: the V/I feedback data
never reaches userspace. The capture codec DAIs power up their
SoundWire capture ports and feed the DSP through a codec-to-codec
control link in the topology (the SP_VI module in the AudioReach
case), so userspace just opens the playback FE. The per-direction
SoundWire stream runtime needed to configure those capture ports is
added by the following qcom sdw patch.

Document the flag in Documentation/sound/soc/multi-direction-codecs.rst.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/sound/soc/index.rst             |   1 +
 .../sound/soc/multi-direction-codecs.rst      | 156 ++++++++++++++++++
 include/sound/soc-dapm.h                      |   2 +
 include/sound/soc.h                           |   8 +
 sound/soc/soc-dapm.c                          |  32 ++++
 sound/soc/soc-pcm.c                           | 139 +++++++++++++---
 6 files changed, 318 insertions(+), 20 deletions(-)
 create mode 100644 Documentation/sound/soc/multi-direction-codecs.rst

diff --git a/Documentation/sound/soc/index.rst b/Documentation/sound/soc/index.rst
index 22878d73f7a5..62d01a0a6e52 100644
--- a/Documentation/sound/soc/index.rst
+++ b/Documentation/sound/soc/index.rst
@@ -18,4 +18,5 @@ The documentation is split into the following sections:-
    jack
    dpcm
    codec-to-codec
+   multi-direction-codecs
    usb
diff --git a/Documentation/sound/soc/multi-direction-codecs.rst b/Documentation/sound/soc/multi-direction-codecs.rst
new file mode 100644
index 000000000000..8d3fa62bb1c6
--- /dev/null
+++ b/Documentation/sound/soc/multi-direction-codecs.rst
@@ -0,0 +1,156 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===========================
+Multi-direction codec DAIs
+===========================
+
+Overview
+========
+
+An ASoC backend (BE) link that bundles **codec DAIs of both directions**
+on a **single-direction CPU DAI** can set
+``snd_soc_dai_link.multi_direction_codecs`` to tell the ASoC core to
+call ``.hw_params`` / ``.hw_free`` on opposite-direction codec DAIs with
+their own direction, instead of skipping them.
+
+Typical use case: a smart-amp speaker protection link where the CPU
+side is a playback-only DMA (e.g. ``WSA_CODEC_DMA_RX_0`` on Qualcomm
+AudioReach), but the codec side exposes both a playback SPKR DAI and a
+companion capture V/I-sense DAI on the same SoundWire bus. Opening the
+playback FE should bring up both the amplifier output chain *and* its
+V/I feedback capture chain atomically, without userspace having to open
+a secondary PCM.
+
+Without the flag, the second codec DAI's ``.hw_params`` is skipped
+because its native direction does not match ``substream->stream``;
+``snd_soc_dai_stream_valid()`` filters it out. With the flag set, the
+ASoC core:
+
+1. Still iterates every codec DAI on the link.
+2. For a codec DAI whose native direction is **opposite** the
+   substream's, calls its ``.hw_params`` / ``.hw_free`` with its own
+   direction (by briefly flipping the substream direction under
+   ``pcm_mutex``, encapsulated in ``soc_pcm_dai_hw_params_at_stream``).
+3. Optionally calls ``.multi_direction_params_fixup`` so the machine
+   driver can rewrite rate/format/channels on a per-codec copy of the
+   params (an 8 kHz / S32_LE V/I-sense codec DAI will not accept a
+   48 kHz / S16_LE playback stream's params verbatim).
+4. Sends start and stop stream events for the opposite direction in
+   prepare and hw_free, so the stream widgets of those codec DAIs power
+   up and down with the link.
+
+Links that do not set the flag retain the pre-existing behaviour
+exactly.
+
+When to use this
+================
+
+Prefer ``multi_direction_codecs`` when:
+
+* the two directions are physically **inseparable** on the codec side
+  (same chip, same wire); and
+* a single open semantically covers both (speaker protection, playback
+  with feedback for echo-reference, haptic/boost feedback); and
+* you do not want userspace to see or manage two PCMs.
+
+Prefer **DPCM FE/BE pairs** when:
+
+* the two directions can be exercised independently; or
+* userspace legitimately needs to control each direction (classic
+  playback + microphone capture).
+
+Prefer a **DAPM supply widget** when:
+
+* only the DAPM power graph (clock, LDO, bias) needs linking, and
+* no ``.hw_params`` plumbing is required on the secondary direction.
+
+Interaction with DAPM
+=====================
+
+DAPM edges are directional and the flag does not change the graph. The
+opposite-direction codec DAIs' stream widgets are powered by the extra
+start and stop stream events the core sends for that direction in
+prepare and hw_free.
+
+Only ``.hw_params`` and ``.hw_free`` are called on the opposite-direction
+codec DAIs. Their ``.startup``, ``.prepare``, ``.trigger``,
+``.shutdown`` and mute callbacks are not, so a codec DAI used this way
+must not depend on them.
+
+Machine-driver example
+======================
+
+A machine driver that bundles V/I-sense capture codec DAIs onto a
+speaker-playback BE link::
+
+    static int wsa_vi_params_fixup(struct snd_soc_pcm_runtime *rtd,
+                                   struct snd_pcm_hw_params *params,
+                                   int stream)
+    {
+        if (stream != SNDRV_PCM_STREAM_CAPTURE)
+            return 0;
+        /* VI capture chain runs at 8kHz / S32_LE / 4ch */
+        hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE)->min      = 8000;
+        hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE)->max      = 8000;
+        hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS)->min  = 4;
+        hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS)->max  = 4;
+        snd_mask_none(hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT));
+        snd_mask_set(hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT),
+                     SNDRV_PCM_FORMAT_S32_LE);
+        return 0;
+    }
+
+    SND_SOC_DAILINK_DEFS(wsa_sp, ...);
+    SND_SOC_DAILINK_REG(wsa_sp);
+
+    static struct snd_soc_dai_link board_dai_links[] = {
+        {
+            .name                           = "WSA Playback",
+            .multi_direction_codecs         = 1,
+            .multi_direction_params_fixup   = wsa_vi_params_fixup,
+            SND_SOC_DAILINK_REG(wsa_sp),
+            /*
+             * codec DAIs include both the playback SPKR DAIs and
+             * their companion capture V/I-sense DAIs on the same
+             * SoundWire bus.
+             */
+        },
+    };
+
+Ordering with other fixups
+==========================
+
+``multi_direction_params_fixup`` runs per codec DAI inside
+``__soc_pcm_hw_params()``, after link-level params have been settled
+and after each codec has its own copy of ``params``::
+
+  snd_soc_link_hw_params()               /* machine driver .hw_params */
+  be_hw_params_fixup()                   /* DPCM only, applied by FE */
+  for each codec DAI:
+      tmp_params = *params
+      if direction-flipped:
+          multi_direction_params_fixup(rtd, &tmp_params, codec_stream)
+      apply ch_map / TDM ch_mask narrowing
+      snd_soc_dai_hw_params(codec_dai, substream, &tmp_params)
+
+The fixup sees the stream's params after link / BE adjustments and
+may rewrite rate, format or channels for the flipped-direction codec
+DAI only. It does not affect the originating stream's params or
+other codecs' ``tmp_params``.
+
+Notes
+=====
+
+* ``multi_direction_params_fixup`` is called with the **flipped**
+  direction so the fixup logic can key off ``stream`` to decide
+  whether the params need rewriting.
+* ``snd_soc_dai_symmetric_set_params()`` runs after the flipped
+  ``.hw_params``. The symmetric-params tracking is per-DAI, so each
+  codec DAI records the format it was called with in its own
+  direction; nothing cross-contaminates.
+* The transient ``substream->stream`` flip is bounded to a single
+  codec DAI's ``.hw_params`` / ``.hw_free`` call and its DAPM update,
+  under ``pcm_mutex``. The codec DAI callbacks see the flipped value,
+  which is the purpose of the flip. ALSA core paths that do not take
+  ``pcm_mutex``, such as ``snd_pcm_info()``, can observe it during that
+  window.
diff --git a/include/sound/soc-dapm.h b/include/sound/soc-dapm.h
index 33c4a3e9c1d4..90e527406a54 100644
--- a/include/sound/soc-dapm.h
+++ b/include/sound/soc-dapm.h
@@ -661,6 +661,8 @@ void snd_soc_dapm_free_widget(struct snd_soc_dapm_widget *w);
 
 /* dapm events */
 void snd_soc_dapm_stream_event(struct snd_soc_pcm_runtime *rtd, int stream, int event);
+void snd_soc_dapm_codec_stream_event(struct snd_soc_pcm_runtime *rtd,
+				     int stream, int event);
 void snd_soc_dapm_stream_stop(struct snd_soc_pcm_runtime *rtd, int stream);
 void snd_soc_dapm_shutdown(struct snd_soc_card *card);
 
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 5abebfa329b5..6fb83ced64fe 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -736,6 +736,11 @@ struct snd_soc_dai_link {
 	int (*be_hw_params_fixup)(struct snd_soc_pcm_runtime *rtd,
 			struct snd_pcm_hw_params *params);
 
+	/* Adjust params for codec DAIs of the other direction */
+	int (*multi_direction_params_fixup)(struct snd_soc_pcm_runtime *rtd,
+					    struct snd_pcm_hw_params *params,
+					    int stream);
+
 	/* machine stream operations */
 	const struct snd_soc_ops *ops;
 	const struct snd_soc_compr_ops *compr_ops;
@@ -770,6 +775,9 @@ struct snd_soc_dai_link {
 	/* This DAI link can route to other DAI links at runtime (Frontend)*/
 	unsigned int dynamic:1;
 
+	/* Also run codec DAIs of the other direction on this BE link */
+	unsigned int multi_direction_codecs:1;
+
 	/* DPCM used FE & BE merged format */
 	unsigned int dpcm_merged_format:1;
 	/* DPCM used FE & BE merged channel */
diff --git a/sound/soc/soc-dapm.c b/sound/soc/soc-dapm.c
index 3ef13d2b1f5e..4bda3e5b930d 100644
--- a/sound/soc/soc-dapm.c
+++ b/sound/soc/soc-dapm.c
@@ -4670,6 +4670,18 @@ static void dapm_stream_event(struct snd_soc_pcm_runtime *rtd, int stream, int e
 	dapm_power_widgets(rtd->card, event, NULL);
 }
 
+static void dapm_codec_stream_event(struct snd_soc_pcm_runtime *rtd,
+				    int stream, int event)
+{
+	struct snd_soc_dai *codec_dai;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai)
+		dapm_dai_stream_event(codec_dai, stream, event);
+
+	dapm_power_widgets(rtd->card, event, NULL);
+}
+
 /**
  * snd_soc_dapm_stream_event - send a stream event to the dapm core
  * @rtd: PCM runtime data
@@ -4691,6 +4703,26 @@ void snd_soc_dapm_stream_event(struct snd_soc_pcm_runtime *rtd, int stream,
 	snd_soc_dapm_mutex_unlock(card);
 }
 
+/**
+ * snd_soc_dapm_codec_stream_event - stream event limited to codec-side DAIs
+ * @rtd: PCM runtime data
+ * @stream: stream direction
+ * @event: stream event
+ *
+ * Variant of snd_soc_dapm_stream_event() that only targets codec-side DAIs.
+ * Used by multi_direction_codecs links to power up/down the flipped-
+ * direction codec widgets without altering the CPU DAI's direction
+ * tracking.
+ */
+void snd_soc_dapm_codec_stream_event(struct snd_soc_pcm_runtime *rtd,
+				     int stream, int event)
+{
+	snd_soc_dapm_mutex_lock(rtd->card);
+	dapm_codec_stream_event(rtd, stream, event);
+	snd_soc_dapm_mutex_unlock(rtd->card);
+}
+EXPORT_SYMBOL_GPL(snd_soc_dapm_codec_stream_event);
+
 void snd_soc_dapm_stream_stop(struct snd_soc_pcm_runtime *rtd, int stream)
 {
 	if (stream == SNDRV_PCM_STREAM_PLAYBACK) {
diff --git a/sound/soc/soc-pcm.c b/sound/soc/soc-pcm.c
index dac353fec4bc..c1b32c5f2f2d 100644
--- a/sound/soc/soc-pcm.c
+++ b/sound/soc/soc-pcm.c
@@ -986,6 +986,13 @@ static int __soc_pcm_prepare(struct snd_soc_pcm_runtime *rtd,
 
 	snd_soc_dapm_stream_event(rtd, substream->stream,
 			SND_SOC_DAPM_STREAM_START);
+	/*
+	 * Only flip codec-side widgets; CPU DAIs must keep their recorded
+	 * direction so later state that reads it stays consistent.
+	 */
+	if (rtd->dai_link->multi_direction_codecs)
+		snd_soc_dapm_codec_stream_event(rtd, substream->stream ^ 1,
+						SND_SOC_DAPM_STREAM_START);
 
 	for_each_rtd_dais(rtd, i, dai) {
 		if (!snd_soc_dai_mute_is_ctrled_at_trigger(dai))
@@ -1032,6 +1039,59 @@ static void soc_pcm_codec_params_fixup(struct snd_pcm_hw_params *params,
 	interval->max = channels;
 }
 
+/*
+ * Call .hw_params on a codec DAI of the other direction, with the substream
+ * direction switched to the DAI's under pcm_mutex.
+ *
+ * Only ->stream is flipped. ->runtime is not; codec .hw_params callbacks
+ * on multi_direction_codecs links read from @params, per convention.
+ */
+static int soc_pcm_dai_hw_params_at_stream(struct snd_soc_dai *dai,
+					   struct snd_pcm_substream *substream,
+					   struct snd_pcm_hw_params *params,
+					   int stream)
+{
+	int saved_stream = substream->stream;
+	int ret;
+
+	if (stream == saved_stream)
+		return snd_soc_dai_hw_params(dai, substream, params);
+
+	substream->stream = stream;
+	ret = snd_soc_dai_hw_params(dai, substream, params);
+	substream->stream = saved_stream;
+	return ret;
+}
+
+/* hw_free counterpart to soc_pcm_dai_hw_params_at_stream(). */
+static void soc_pcm_dai_hw_free_at_stream(struct snd_soc_dai *dai,
+					  struct snd_pcm_substream *substream,
+					  int rollback, int stream)
+{
+	int saved_stream = substream->stream;
+
+	if (stream == saved_stream) {
+		snd_soc_dai_hw_free(dai, substream, rollback);
+		return;
+	}
+
+	substream->stream = stream;
+	snd_soc_dai_hw_free(dai, substream, rollback);
+	substream->stream = saved_stream;
+}
+
+/* DAPM counterpart, so the DAI's own direction widget gets updated */
+static void soc_pcm_dapm_update_dai_at_stream(struct snd_pcm_substream *substream,
+					      struct snd_pcm_hw_params *params,
+					      struct snd_soc_dai *dai, int stream)
+{
+	int saved_stream = substream->stream;
+
+	substream->stream = stream;
+	snd_soc_dapm_update_dai(substream, params, dai);
+	substream->stream = saved_stream;
+}
+
 static int soc_pcm_hw_clean(struct snd_soc_pcm_runtime *rtd,
 			    struct snd_pcm_substream *substream, int rollback)
 {
@@ -1053,6 +1113,10 @@ static int soc_pcm_hw_clean(struct snd_soc_pcm_runtime *rtd,
 
 	/* run the stream event */
 	snd_soc_dapm_stream_stop(rtd, substream->stream);
+	/* Flip only codec-side widgets; see __soc_pcm_prepare(). */
+	if (rtd->dai_link->multi_direction_codecs)
+		snd_soc_dapm_codec_stream_event(rtd, substream->stream ^ 1,
+						SND_SOC_DAPM_STREAM_STOP);
 
 	/* free any machine hw params */
 	snd_soc_link_hw_free(substream, rollback);
@@ -1060,11 +1124,30 @@ static int soc_pcm_hw_clean(struct snd_soc_pcm_runtime *rtd,
 	/* free any component resources */
 	snd_soc_pcm_component_hw_free(substream, rollback);
 
-	/* now free hw params for the DAIs  */
-	for_each_rtd_dais(rtd, i, dai)
+	/*
+	 * CPU DAIs go through the unflipped path only, mirroring
+	 * __soc_pcm_hw_params(). Only codec DAIs can be direction-flipped
+	 * on a multi_direction_codecs link.
+	 */
+	for_each_rtd_cpu_dais(rtd, i, dai)
 		if (snd_soc_dai_stream_valid(dai, substream->stream))
 			snd_soc_dai_hw_free(dai, substream, rollback);
 
+	for_each_rtd_codec_dais(rtd, i, dai) {
+		int codec_stream = substream->stream;
+
+		if (!snd_soc_dai_stream_valid(dai, codec_stream)) {
+			if (!rtd->dai_link->multi_direction_codecs)
+				continue;
+			codec_stream ^= 1;
+			if (!snd_soc_dai_stream_valid(dai, codec_stream))
+				continue;
+		}
+
+		soc_pcm_dai_hw_free_at_stream(dai, substream, rollback,
+					      codec_stream);
+	}
+
 	return 0;
 }
 
@@ -1114,30 +1197,44 @@ static int __soc_pcm_hw_params(struct snd_pcm_substream *substream,
 		goto out;
 
 	for_each_rtd_codec_dais(rtd, i, codec_dai) {
-		unsigned int ch_mask = snd_soc_dai_tdm_mask_get(codec_dai, substream->stream);
+		int codec_stream = substream->stream;
+		unsigned int ch_mask;
 		struct snd_soc_dai_link_ch_map *ch_maps;
 		int j;
 
 		/*
 		 * Skip CODECs which don't support the current stream type,
-		 * the idea being that if a CODEC is not used for the currently
-		 * set up transfer direction, it should not need to be
-		 * configured, especially since the configuration used might
-		 * not even be supported by that CODEC. There may be cases
-		 * however where a CODEC needs to be set up although it is
-		 * actually not being used for the transfer, e.g. if a
-		 * capture-only CODEC is acting as an LRCLK and/or BCLK master
-		 * for the DAI link including a playback-only CODEC.
-		 * If this becomes necessary, we will have to augment the
-		 * machine driver setup with information on how to act, so
-		 * we can do the right thing here.
+		 * unless the link runs them in their own direction.
 		 */
-		if (!snd_soc_dai_stream_valid(codec_dai, substream->stream))
-			continue;
+		bool direction_flipped = false;
+
+		if (!snd_soc_dai_stream_valid(codec_dai, codec_stream)) {
+			if (!rtd->dai_link->multi_direction_codecs)
+				continue;
+			codec_stream ^= 1;
+			if (!snd_soc_dai_stream_valid(codec_dai, codec_stream))
+				continue;
+			direction_flipped = true;
+		}
+
+		ch_mask = snd_soc_dai_tdm_mask_get(codec_dai, codec_stream);
 
 		/* copy params for each codec */
 		tmp_params = *params;
 
+		/* The substream params describe the other direction */
+		if (direction_flipped && rtd->dai_link->multi_direction_params_fixup) {
+			int fret;
+
+			fret = rtd->dai_link->multi_direction_params_fixup(rtd,
+									   &tmp_params,
+									   codec_stream);
+			if (fret < 0) {
+				ret = fret;
+				goto out;
+			}
+		}
+
 		/* fixup params based on TDM or ch_map masks */
 		if (!ch_mask) {
 			for_each_rtd_ch_maps(rtd, j, ch_maps)
@@ -1148,13 +1245,15 @@ static int __soc_pcm_hw_params(struct snd_pcm_substream *substream,
 		if (ch_mask)
 			soc_pcm_codec_params_fixup(&tmp_params, ch_mask);
 
-		ret = snd_soc_dai_hw_params(codec_dai, substream,
-					    &tmp_params);
-		if(ret < 0)
+		ret = soc_pcm_dai_hw_params_at_stream(codec_dai, substream,
+						      &tmp_params,
+						      codec_stream);
+		if (ret < 0)
 			goto out;
 
 		snd_soc_dai_symmetric_set_params(codec_dai, &tmp_params);
-		snd_soc_dapm_update_dai(substream, &tmp_params, codec_dai);
+		soc_pcm_dapm_update_dai_at_stream(substream, &tmp_params,
+						  codec_dai, codec_stream);
 	}
 
 	for_each_rtd_cpu_dais(rtd, i, cpu_dai) {
-- 
2.53.0

