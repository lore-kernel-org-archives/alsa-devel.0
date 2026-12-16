Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073BB606A31D
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WnK5blXV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFtSO3Lp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c++iUvK5
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id EEC2260260;
	Wed, 16 Dec 2026 18:10:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz EEC2260260
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797441018;
	bh=Ms2Bek6y7CLKZClVizDrkatYnf6svYMr8dK3wQrc29k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=WnK5blXV0eB8T0jmey1DT8wrJShtareCYBgR6/GRprGX3vgSUZjfj8UHnryvQtOFS
	 //CIZsRk8yUgCmHYRwSx6q5jVoKB2Zb//Dg7YmIqX6SLyjjjUjlIkm9B5rOOJCWlYL
	 flNI18GOd42EUX5P8mXCktlaAUSo0YEG195p2+Iw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A7850F806FC; Wed, 16 Dec 2026 18:03:47 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5E30FF89847;
	Wed, 16 Dec 2026 18:03:47 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5BB3FF806BE; Wed, 16 Dec 2026 09:04:11 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797408248;
	b=ITfx3Roz5mYKPFo8V7aOrBT0lYx8ty3JA7b2cJWtFf1HzEVhjVdatGmKQQwbpUWD3fFK
	 tLuYKWggU6nugEBbnMMSU5jiIf2aufozZ1f1fwhU7OUazAZHtx/P8JNItRzd73NP8Ho1V
	 vk0Irj20U/PWJYhDGGhsODS0pylZrs5bsTmadk5imn2jrGsi9pjEZfwnNscFt75Tv0888
	 i7hQ0rEPNZxnE5hv9BJrKe7gUeHqnG1zgesP5pBL481KHJctV4V/GHDp9AgzO4Nb7uSA4
	 tIPOYmToXIDUSjchZqRi7zpt4rzaKbskFphC1/sKu5Or4x4ZSiqh4mwBo3RwDw+fNfA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797408248;
	h=DKIM-Signature:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 MIME-Version;
	bh=Ms2Bek6y7CLKZClVizDrkatYnf6svYMr8dK3wQrc29k=;
	b=cQioEirsSKo9GeiMilCjawI1sxfOxAE0k1YCTdBn3jrc6xjqOc3HPEcNJLjbXG7o+mh2
	 k8sBtApmkK91NO8V7MWi6juX4a0RAErfM7l4cSxzkt/FlE1RI5sLFjl9e1HiryR9E+smp
	 7x05N4fag0+3Bin8YaRXnCGXxQM0GQoaNlI5waz9OKPbQ6Mu3OXqfAmt1kExkQjoyCQyX
	 ozZtYzkLtCTLMRO2Dd9ezFlWdqCLfXTvtR4lrNt0EQQKdbuPM5SbukqLJLJGwAfcm5u06
	 Cwz8hlj1sfU8qbgamk+BNH/2NXdmxL8BAhbGBRItLZamfx6IV1fewB8YtDrAVrAkvEQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=FFtSO3Lp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=c++iUvK5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 80670F8012B
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 09:04:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 80670F8012B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256
 header.s=qcppdkim1 header.b=FFtSO3Lp;
	dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=c++iUvK5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG7wZXp2956201
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=o4p3BwNAvim
	WqAyvD+ROyKmjIRKQWH8/grq/h4oGdTU=; b=FFtSO3Lp+PXBgesZM8Z8KUslLt+
	x6h5pmFUZ7pHTKOgdmKRqlj0WVbjZyQgO3ytAu8zhIN8yIy94rpkadQh8GeRZnsE
	LSoAAbTeYAIcKt83eI7micJhuRXoiBoV50veyOytJcAsPItoPvr0FZFqp8KjG+/w
	LhkuO+uiGOcGoST9I9BOnlJGCNlk18TyCeKXIXPK0OWIuDiUXNNIOLvf12Jm8158
	uSj6cia3WveDm1kL8b6HB9pqYi890fTvo1Ik7owdpUZqsFmE8Qi4XLylo31ZJYDY
	CEleXmgoeI1QdjGe0DOQ+t6HQ/dkWc1LMqMMVf2SC4HU2CO2ZvF9WXALu2Q==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1buw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <alsa-devel@alsa-project.org>; Wed, 16 Dec 2026 08:04:05 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-98a829c43f3so352272241.1
        for <alsa-devel@alsa-project.org>;
 Wed, 16 Dec 2026 00:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408245; x=1798013045;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4p3BwNAvimWqAyvD+ROyKmjIRKQWH8/grq/h4oGdTU=;
        b=c++iUvK5b4o2zxyv6zjZbV7AsUcI3nAS12sfFGWMmOled2FKNPDAUFL5m51i8YPwFd
         EgWLsICYHZBII9jo7Ld7BrqObgcBC+Ue93wugMjYfSQZgO4aMR8bOz+0ONmro3suC6/O
         9+EKRUbhSB4eZwG9vxl0XCWtcMMS+8FDV94inPPjn0IheWNT0IYKQHB4b8A1SlQSSHKU
         P5wt1Rqs/deC+6YTr0/PXI1IgjlOd0J9ws3tsjodZTZns6t5+YwpWKop87WtVlbrCks+
         /QriksojUzQoUOGMghNWFMJIWsVcfx+grxZNVpqSS6xuuzGxZUrwiLrT3COj/CkEYgrR
         K+Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408245; x=1798013045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o4p3BwNAvimWqAyvD+ROyKmjIRKQWH8/grq/h4oGdTU=;
        b=Wam9HY9/VdPJ1RY5mhmC6U9mvUR1Sk27sXJKV4vyYYQ/9t6Yu9TYtPaXjtIBIT3cuV
         oyxj+5U8IJME5SFKZ6skjE13TdWmXyyW4wacOeJRbsY8MOHd1Z8GGNf8vBboNwRwZE+C
         WUj16jIavcWL99Uf8ZOoPkFTZof0Ke6PVzRhdoL/9NIIJq5TubxfNXV+SoFN8FcNEtM3
         ZtOsPlRuYMRfv4znEZvbYt1az2DZiiL0PnwU1NjtDCTHErbH7hl+4Y+JwAN06FJcP/Ys
         WpvNQc0+7ns2CiVUYO1ig3/hRZwsX0iIarPBJyc6BrVXY+jM+JgajJRXKF2eb9VVk2sh
         jYCA==
X-Forwarded-Encrypted: i=1;
 AL+hErHCgbPPscISiHgGxYe+wst0ozJ1Ocnc9jnepzPi7zWu6UuQAzBboVfSvtd6MIIDeHwIu9EXFG2xj1nx@alsa-project.org
X-Gm-Message-State: AB4q+uGf+bHjCQaK7NWc2C2WWLyXekZSM7KNRaG+pImUMUC5Fl0TW6LM
	1u4sOy9s8cFlITRBv5NfCJ21Go1Smq1a49sMGNhkMjEzJB+3Qud+CFdDB++Gcj7REnxxl3hnJaa
	IE4Yzi3hmMxJI47ZdY4NZS+INTHsURN4rfkK5/BMJbid+xRMSYpWiKjWtn7EJwlkNfg==
X-Gm-Gg: AZFdTZcJOqt/2AbBPoV89gcU47O+0PEdPFfehK08MgZkUp4HyClMk/xu3u8tpqyREJ3
	lfgkYAozouN+SnjrZCeW4pPN5ROqDJxRQXSu1QFuqRkrj2KFhcCyGUMjSpMUlYTci79xUC/0F+v
	AoF74jJBAHzOh1QqwF4DSfrLEnaY+ffJAPaAjfAgyK9ChFWq54yGPJsXYy80G8O7gXDBck1VXAW
	/MQTWoKY5vhkBGAOXADuOkUFV2m+p0sfqMtkz6IMfxt0mbAnvdzdFKcZJJfKXF0Kk/rETVaCn18
	IoW7S65B9wP1BOKt5tp3VshHK2aJFmvZ3NiR2ktXZw6mNJzH5zgpfX3+iitNI3W10AColH2vwgK
	vZak3tNuVoj/5IGI+jcDRYoJhQBuVfbt5nBT0pAooseUD7mCl/ul9Y5YIS2WZiUI7yimd4ul31A
	s=
X-Received: by 2002:a05:6102:5689:b0:7d9:36c7:2ba1 with SMTP id
 ada2fe7eead31-7dbd25c3a8bmr486523137.23.1797408244675;
        Wed, 16 Dec 2026 00:04:04 -0800 (PST)
X-Received: by 2002:a05:6102:5689:b0:7d9:36c7:2ba1 with SMTP id
 ada2fe7eead31-7dbd25c3a8bmr486500137.23.1797408244050;
        Wed, 16 Dec 2026 00:04:04 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:03 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 14/25] ASoC: qcom: audioreach: add speaker protection
 calibration trigger infrastructure
Date: Wed, 16 Dec 2026 08:03:12 +0000
Message-ID: <20261216080323.19893-15-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245f5 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=-6wKo-4vjbVvIDpHPI4A:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: KVaTmzX-fzOn0AAAl8GwNtHh08O-RWMh
X-Proofpoint-GUID: KVaTmzX-fzOn0AAAl8GwNtHh08O-RWMh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX7wcNHGLpPR+P
 QmbBAbVppC8AbMiHPiKv5YaAoR/UJf2nAfGSQkLg0GSDaImMSkXXqZidf4yZnR6ZPH9tKUdLPNQ
 nL8pScvaAGgzOmejUjFvXmdvyUhcvps=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX363+rw4JTgqJ
 5EaXrOb2oUhTf4UmOLO8B9MnnDElsEkQ4dtChYCI62xle0yhffQr4CVOZHyTVkzbDw33TmV85A9
 Ro5sEzUwHksdVbgyerbWHpwRgCiXqeb/crCYVfPCItUC2gHSJgEOgjbO1ika5cI8OQkt5qt3tDS
 ZwqGnXyqgTlWFpJeFvWoNf28J4hRCT6Hhl/F3KXrHwFXFkM+c5ye6xkKXuCVH7X7Kviwtk5IjpK
 AyRnQf2SKYFjP0sK9Pw0Tg+H/tnsyyhKHcCQzWw8vo0ehHdnzSTHQQt2P6H65hNkBKTPpkWaBQU
 l43MmAdRBaoSa+LcZFuN9b5lJe+hrvcCaX+8dSnxr5ClLH68PxLZKNZMancgKq+u04YfKQlnazt
 kbsrJmgFXKaibEAN9O6FXNXAerrYQrbEItInNY2tm5tHm/Lirop7ovre5i0p+kEn/xflIFGjS+u
 bOed5blyd3sz3ilRMOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031
X-MailFrom: srinivas.kandagatla@oss.qualcomm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: D6X4YAKKBMSD6LQVJXSNZ6CGWM5UJZAO
X-Message-ID-Hash: D6X4YAKKBMSD6LQVJXSNZ6CGWM5UJZAO
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:02:31 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/D6X4YAKKBMSD6LQVJXSNZ6CGWM5UJZAO/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Introduce the speaker protection operation mode as an internal state
(default Normal) and a write-only edge trigger to start a calibration
run:

 - sp_operation_mode holds the current mode;
   audioreach_get_sp_operation_mode() exposes it as read-only status
   for userspace kcontrols.
 - audioreach_trigger_sp_calibration() flips Normal -> Calibration via
   cmpxchg, returning -EBUSY if a run is already in flight, and arms a
   60 s watchdog to bound the armed state.
 - On the DSP reporting terminal state for every speaker, the mode
   auto-returns to Normal and the watchdog is cancelled. The VI module
   path uses the current mode on the next configure.

The calibration run is edge-triggered rather than a user-visible mode
so a stale alsactl state file cannot flip the DSP into Calibration and
nothing can leave the system stuck there.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 258 +++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/audioreach.h |   5 +
 sound/soc/qcom/qdsp6/q6apm.c      |   8 +
 3 files changed, 212 insertions(+), 59 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index c132610a8391..42efa9a229e9 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -5,6 +5,7 @@
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
 #include <sound/pcm.h>
@@ -13,6 +14,8 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+static u32 sp_operation_mode;
+
 enum sp_vi_cali_state {
 	SP_VI_CALI_IDLE,	/* Not calibrating */
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
@@ -1466,6 +1469,103 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+u32 audioreach_get_sp_operation_mode(void)
+{
+	return READ_ONCE(sp_operation_mode);
+}
+
+/*
+ * Calibration is edge-triggered rather than a user-visible mode. Guard
+ * against a trigger write while a run is still in flight, and bound the
+ * armed state with a watchdog so a trigger without a matching playback
+ * does not leave the system in Calibration forever.
+ */
+#define SP_CAL_WATCHDOG_SECS	60
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
+static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
+
+static bool sp_vi_cali_state_is_terminal(u32 state);
+static const char *sp_vi_cali_state_name(u32 state);
+
+/*
+ * Close an armed run, mark unfinished slots inactive, and flag the result
+ * as ABORTED so userspace can tell this attempt from an earlier one.
+ * Returns true if an armed run was actually closed.
+ */
+static bool audioreach_sp_close_vi_run(struct device *dev)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return false;
+
+	sp_vi_r0.armed = false;
+	sp_vi_r0.state = SP_VI_CALI_ABORTED;
+
+	for (i = 0; i < MAX_SP_VI_SPEAKERS; i++) {
+		u32 state = sp_vi_r0.last_state[i];
+
+		/* Slot never reported: not part of this run */
+		if (!sp_vi_r0.seen_states[i])
+			continue;
+
+		if (sp_vi_cali_state_is_terminal(state))
+			continue;
+
+		if (dev)
+			dev_info(dev, "VI calibration channel %u: aborted while %s\n",
+				 i, sp_vi_cali_state_name(state));
+		sp_vi_r0.last_state[i] = VI_CALIBRATION_STATE_INACTIVE;
+	}
+
+	return true;
+}
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) !=
+	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
+		return;
+
+	audioreach_sp_close_vi_run(NULL);
+	pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+}
+
+/* Finish before writing the mode so a trigger racing in cannot be clobbered */
+static void audioreach_sp_finish_calibration(void)
+{
+	cancel_delayed_work_sync(&sp_cal_watchdog);
+	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+}
+
+/*
+ * Drain the calibration state so a later APM rebind does not see the mode
+ * stuck in Calibration (or a stale sp_vi_r0.armed) from the previous bind.
+ */
+void audioreach_sp_shutdown(void)
+{
+	cancel_delayed_work_sync(&sp_cal_watchdog);
+	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+	audioreach_sp_close_vi_run(NULL);
+}
+EXPORT_SYMBOL_GPL(audioreach_sp_shutdown);
+
+int audioreach_trigger_sp_calibration(void)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
+		    PARAM_ID_SP_VI_OP_MODE_CALIBRATION) !=
+	    PARAM_ID_SP_VI_OP_MODE_NORMAL)
+		return -EBUSY;
+
+	schedule_delayed_work(&sp_cal_watchdog,
+			      SP_CAL_WATCHDOG_SECS * HZ);
+	return 0;
+}
+
 static bool sp_vi_cali_state_is_failure(u32 state)
 {
 	return state == VI_CALIBRATION_STATE_FAILED ||
@@ -1513,77 +1613,88 @@ void audioreach_vi_calibration_event(struct device *dev,
 {
 	bool decisive = true;
 	bool success = true;
+	bool finish = false;
 	unsigned int i;
 	u32 bit;
 
-	guard(mutex)(&sp_vi_r0_lock);
+	scoped_guard(mutex, &sp_vi_r0_lock) {
+		/* A zero-channel event has no per-speaker payload to advance the run */
+		if (!num_ch)
+			return;
 
-	/* A zero-channel event has no per-speaker payload to advance the run */
-	if (!num_ch)
-		return;
+		if (!sp_vi_r0.armed)
+			return;
 
-	if (!sp_vi_r0.armed)
-		return;
-
-	/* First event of this run: drop the previous result */
-	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
-		sp_vi_r0.state = SP_VI_CALI_RUNNING;
-		sp_vi_r0.num_ch = 0;
-		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
-	}
+		/* First event of this run: drop the previous result */
+		if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
+			sp_vi_r0.state = SP_VI_CALI_RUNNING;
+			sp_vi_r0.num_ch = 0;
+			memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+		}
 
-	for (i = 0; i < num_ch; i++) {
-		u32 state = cali->cali_param[i].state;
+		for (i = 0; i < num_ch; i++) {
+			u32 state = cali->cali_param[i].state;
 
-		if (sp_vi_cali_state_is_failure(state))
-			success = false;
-		else if (!sp_vi_cali_state_is_terminal(state))
-			decisive = false;
+			if (sp_vi_cali_state_is_failure(state))
+				success = false;
+			else if (!sp_vi_cali_state_is_terminal(state))
+				decisive = false;
 
-		bit = BIT(min_t(u32, state, SP_VI_CALI_UNKNOWN_STATE_BIT));
-		if (!(sp_vi_r0.seen_states[i] & bit)) {
-			sp_vi_r0.seen_states[i] |= bit;
-			dev_info(dev, "VI calibration channel %u: %s\n",
-				 i, sp_vi_cali_state_name(state));
+			bit = BIT(min_t(u32, state, SP_VI_CALI_UNKNOWN_STATE_BIT));
+			if (!(sp_vi_r0.seen_states[i] & bit)) {
+				sp_vi_r0.seen_states[i] |= bit;
+				dev_info(dev, "VI calibration channel %u: %s\n",
+					 i, sp_vi_cali_state_name(state));
+			}
 		}
-	}
 
-	if (!decisive)
-		return;
+		if (!decisive)
+			return;
 
-	sp_vi_r0.armed = false;
-	sp_vi_r0.state = success ? SP_VI_CALI_SUCCESS : SP_VI_CALI_FAILED;
-	sp_vi_r0.num_ch = num_ch;
+		sp_vi_r0.armed = false;
+		sp_vi_r0.state = success ? SP_VI_CALI_SUCCESS : SP_VI_CALI_FAILED;
+		sp_vi_r0.num_ch = num_ch;
 
-	for (i = 0; i < num_ch; i++) {
-		int r0_int, r0_frac;
+		for (i = 0; i < num_ch; i++) {
+			int r0_int, r0_frac;
 
-		if (cali->cali_param[i].state == VI_CALIBRATION_STATE_FAILED) {
-			r0_int = sp_vi_q24_to_int_frac(cali->cali_param[i].r0_cali_q24,
-						       &r0_frac);
-			dev_warn(dev, "VI calibration channel %u: R0 %d.%03d ohms out of range\n",
-				 i, r0_int, r0_frac);
-			continue;
-		}
-		if (sp_vi_cali_state_is_failure(cali->cali_param[i].state))
-			continue;
+			if (cali->cali_param[i].state == VI_CALIBRATION_STATE_FAILED) {
+				r0_int = sp_vi_q24_to_int_frac(cali->cali_param[i].r0_cali_q24,
+							       &r0_frac);
+				dev_warn(dev, "VI calibration channel %u: R0 %d.%03d ohms out of range\n",
+					 i, r0_int, r0_frac);
+				continue;
+			}
+			if (sp_vi_cali_state_is_failure(cali->cali_param[i].state))
+				continue;
 
-		sp_vi_r0.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+			sp_vi_r0.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
 
-		r0_int = sp_vi_q24_to_int_frac(sp_vi_r0.r0_cali_q24[i], &r0_frac);
-		dev_info(dev, "VI calibration channel %u: R0 %d.%03d ohms (Q24 %d)\n",
-			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
+			r0_int = sp_vi_q24_to_int_frac(sp_vi_r0.r0_cali_q24[i], &r0_frac);
+			dev_info(dev, "VI calibration channel %u: R0 %d.%03d ohms (Q24 %d)\n",
+				 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
+		}
+
+		dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
+		finish = true;
 	}
 
-	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
+	/*
+	 * Edge-triggered: the mode auto-returns to Normal on terminal state.
+	 * Dropped sp_vi_r0_lock first: cancel_delayed_work_sync() in
+	 * audioreach_sp_finish_calibration() waits for the watchdog, which
+	 * itself takes sp_vi_r0_lock via audioreach_sp_close_vi_run().
+	 */
+	if (finish)
+		audioreach_sp_finish_calibration();
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module,
-					 uint32_t operation_mode)
+					 const struct audioreach_module_config *mcfg)
 {
 	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
-					 operation_mode);
+					 mcfg->sp_op_mode);
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
@@ -1621,12 +1732,15 @@ static void audioreach_arm_vi_calibration(void)
 
 	sp_vi_r0.armed = true;
 	memset(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states));
+	/* Clear so the per-channel state kcontrol does not report stale slots */
+	memset(sp_vi_r0.last_state, 0, sizeof(sp_vi_r0.last_state));
 }
 
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
 {
+	u32 mode = mcfg->sp_op_mode;
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
 	struct apm_module_sp_vi_channel_map_cfg *cm_cfg;
@@ -1650,11 +1764,13 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
-	audioreach_arm_vi_calibration();
+	if (mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION) {
+		audioreach_arm_vi_calibration();
 
-	rc = audioreach_register_events(graph, module);
-	if (rc)
-		return rc;
+		rc = audioreach_register_events(graph, module);
+		if (rc)
+			goto unwind_cal;
+	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
 	/* Channel mapping for Isense and Vsense, thus twice number of speakers. */
@@ -1664,8 +1780,10 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	payload_size = op_sz + cm_sz + ex_sz;
 
 	pkt = audioreach_alloc_apm_cmd_pkt(payload_size, APM_CMD_SET_CFG, 0);
-	if (IS_ERR(pkt))
-		return PTR_ERR(pkt);
+	if (IS_ERR(pkt)) {
+		rc = PTR_ERR(pkt);
+		goto unwind_cal;
+	}
 
 	p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
 
@@ -1678,7 +1796,7 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	/* The DSP calls this field num_speakers for the VI module */
 	op_cfg->cfg.num_channels = num_speakers;
-	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+	op_cfg->cfg.operation_mode = mode;
 	p += op_sz;
 
 	cm_cfg = p;
@@ -1714,6 +1832,21 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	kfree(pkt);
 
+	if (rc)
+		goto unwind_cal;
+
+	return rc;
+
+unwind_cal:
+	/*
+	 * Roll Calibration back to Normal, otherwise sp_operation_mode stays
+	 * in Calibration until the 60 s watchdog fires and subsequent prepares
+	 * keep programming the DSP in Calibration mode.
+	 */
+	if (mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION) {
+		audioreach_sp_close_vi_run(graph->dev);
+		audioreach_sp_finish_calibration();
+	}
 	return rc;
 }
 
@@ -1769,18 +1902,25 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_gapless_set_media_format(graph, module, cfg);
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
-		rc = audioreach_speaker_protection(graph, module,
-						   PARAM_ID_SP_OP_MODE_CALIBRATION);
+		rc = audioreach_speaker_protection(graph, module, cfg);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
 		break;
-	case MODULE_ID_SPEAKER_PROTECTION_VI:
+	case MODULE_ID_SPEAKER_PROTECTION_VI: {
+		bool vi_armed;
+
 		rc = audioreach_speaker_protection_vi(graph, module, cfg);
+		vi_armed = !rc && cfg->sp_op_mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
-
+		/* Roll calibration back if static_cfg or enable failed after VI armed */
+		if (rc && vi_armed) {
+			audioreach_sp_close_vi_run(graph->dev);
+			audioreach_sp_finish_calibration();
+		}
 		break;
+	}
 	case MODULE_ID_AUDIO_IF_SOURCE:
 	case MODULE_ID_AUDIO_IF_SINK:
 		rc = audioreach_audio_if_set_media_format(graph, module, cfg);
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 062727d09612..9774c6edd421 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1071,6 +1071,8 @@ struct audioreach_module_config {
 	u16	slot_width;
 	struct snd_codec codec;
 	u8 channel_map[PCM_MAX_NUM_CHANNEL];
+	/* Speaker protection mode sampled once per prepare, shared by SP and SP_VI */
+	u32 sp_op_mode;
 };
 
 /* Packet Allocation routines */
@@ -1113,9 +1115,12 @@ int audioreach_gain_set_vol_ctrl(struct q6apm *apm,
 int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      const struct audioreach_module *module,
 			      uint32_t param_id, uint32_t param_val);
+u32 audioreach_get_sp_operation_mode(void);
+int audioreach_trigger_sp_calibration(void);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_sp_shutdown(void);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..352ebffdbd3e 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -453,6 +453,9 @@ int q6apm_graph_media_format_pcm(struct q6apm_graph *graph, struct audioreach_mo
 	struct audioreach_module *module;
 	int ret;
 
+	/* Sample once so SP and SP_VI both program the same mode on this prepare */
+	cfg->sp_op_mode = audioreach_get_sp_operation_mode();
+
 	list_for_each_entry(sgs, &info->sg_list, node) {
 		list_for_each_entry(container, &sgs->container_list, node) {
 			list_for_each_entry(module, &container->modules_list, node) {
@@ -953,6 +956,11 @@ static void apm_remove(gpr_device_t *gdev)
 	g_apm = NULL;
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
+	/*
+	 * Unregister first so no kcontrol put can race in and re-schedule
+	 * the file-static sp_cal_watchdog after we cancel it here.
+	 */
+	audioreach_sp_shutdown();
 }
 
 struct audioreach_module *q6apm_find_module_by_mid(struct q6apm_graph *graph, uint32_t mid)
-- 
2.53.0

