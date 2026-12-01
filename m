Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFD6606A68C
	for <alsa-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=XTc2bBeg
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 622EC6020F;
	Tue,  1 Dec 2026 07:50:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 622EC6020F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796107864;
	bh=uEfRJVzFzCBsd9LCQ4KTwGiLxw7mGVjbLDRuBoiMQZM=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=XTc2bBeg4gs3Z77TT2K5CdSj33/4j5uWMIgqEruJm4eAL7a9OwFLAPz7iU0ueNZ6g
	 Ofhiw0yd4SXPPitNspsklFrJPUurJai6xcD2yAoZVBLdnG9OL7XGeIC8egEofje5tW
	 mbt2FoQX4rVCtS9zqJJQH8HjmGdPe0TxP17afoVU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 175F3F8053D; Tue,  1 Dec 2026 07:50:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7EB62F805F4;
	Tue,  1 Dec 2026 07:50:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4EEADF80537; Tue,  1 Dec 2026 07:50:25 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796107824;
	b=g1rv/dhPaC41N0esCHMA5wGNzwxDMHKdbqeopsry8dwtp0UIwotWyfzGWEOy+2ewCUhf
	 bRi5yapBa8tTPCnRLuPa2yseB85SkLu8yBYPW0U6U9RZ00stLNWU5pEp0K2wHVv1MS/tK
	 hINKS8PfQ4YjtTSB2XBQ1rSOLxh6iU1jedI8cEdgr2lwFr2jk47/868KwaV/oFqwekKt6
	 8Jhz59aFA/+yVeZnJunYBVPqY58CSRdSjfAPSQ17o9CsFhnnOHoqNJVMcMNRogfkoe6EH
	 uE9+oVDmP6Ba9fYy/LFWDg4ST2LgvF/V8TuDW1qF1KfK98xU0fAWWAcTiN8Ehqc6Ywg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796107824;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=uEfRJVzFzCBsd9LCQ4KTwGiLxw7mGVjbLDRuBoiMQZM=;
	b=ILAfvPeUONg66urE5s4an7wDEkjxE33QVSPdrcWtJrXmYOjtC+HU/AjcJw3016yY2U6d
	 VwD0JGr8uvY0/ssaMdiY2Nx/4N2wCXgCZAhuTgJL8Z+H6Lhn70addfk6tspTDvbKzyNvl
	 MTJVj0hVgNCzh9N5gwFk2IqWXr4CycUvMshWM/Afyz4nnisQYaPw7r9y3bl+QbX3XMAI9
	 fFqWmtEbq4LFU0DkoUCSLmQCnWSVeBYxb5IceB+diCk0B0pekNijOKMegUUvA5rPAz/f6
	 BC2k1fRJ7F7YpXaGvCY8BdzOYETtmUmzvohMh+qXiDpys8KREtVMm7agg5i5YP8VAXw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 2BD62F8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 07:50:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2BD62F8012A
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub issues - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ed0e8c6fcb8000-webhooks-bot@alsa-project.org>
In-Reply-To: <18ed0e8c6f821800-webhooks-bot@alsa-project.org>
References: <18ed0e8c6f821800-webhooks-bot@alsa-project.org>
Subject: HDA ACP endpoints expose English speaker and microphone names on
 Swedish locale
Date: Tue,  1 Dec 2026 07:50:25 +0100 (CET)
Message-ID-Hash: WHW6LXRJCJOCWPBARU3WUD3GHZAXHDNW
X-Message-ID-Hash: WHW6LXRJCJOCWPBARU3WUD3GHZAXHDNW
X-MailFrom: github@alsa-project.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WHW6LXRJCJOCWPBARU3WUD3GHZAXHDNW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgaXNzdWUgIzkzNSB3YXMgb3BlbmVkIGZyb20geWVh
Z2VyOgoKIyMjIFN1bW1hcnkKVGhlIGRlZmF1bHQgVUNNIHByb2ZpbGUgZXhwb3NlcyB0aGUgYnVp
bHQtaW4gc3BlYWtlciBhbmQgZGlnaXRhbCBtaWNyb3Bob25lIHdpdGggRW5nbGlzaCBuYW1lcyBv
biBhIFN3ZWRpc2ggVWJ1bnR1IHN5c3RlbS4gVGhpcyBpcyBhIGxvY2FsaXphdGlvbi91c2FiaWxp
dHkgaXNzdWU6IEdOT01FJ3MgYXVkaW8gT1NEIGFuZCBzb3VuZCBzZXR0aW5ncyBzaG93IOKAnFNw
ZWFrZXLigJ0gLyDigJxEaWdpdGFsIE1pY3JvcGhvbmXigJ0gaW5zdGVhZCBvZiBTd2VkaXNoIGxh
YmVscy4KCiMjIyBIYXJkd2FyZQotIEhQIExhcHRvcCAxNS1mYzB4eHggKGJvYXJkIDhEQzcpCi0g
QXVkaW8gY29udHJvbGxlcjogQU1EIEFDUCwgUENJIDEwMjI6MTVlMywgc3Vic3lzdGVtIDEwM2M6
OGRjNwotIENvZGVjOiBSZWFsdGVrIEFMQzIzNiAoSERBOjEwZWMwMjM2LDEwM2M4ZGM3LDAwMTAw
MDAyKQotIEFDUCBkaWdpdGFsIG1pY3JvcGhvbmUgUENNOiBgRE1JQyBjYXB0dXJlIGRtaWMtaGlm
aS0wYAoKIyMjIFNvZnR3YXJlCi0gVWJ1bnR1IDI2LjEwCi0gYWxzYS11Y20tY29uZiAxLjIuMTYu
MS0xdWJ1bnR1MQotIFBpcGVXaXJlIDEuNi44LTF1YnVudHU0Ci0gV2lyZVBsdW1iZXIgMC41LjE3
LTF1YnVudHUxCi0gU3lzdGVtIGxvY2FsZTogc3ZfU0UuVVRGLTgKCiMjIyBPYnNlcnZlZCBiZWhh
dmlvcgpUaGUgZGVmYXVsdCBzcGVha2VyIG5vZGUgaGFzIGBkZXZpY2UucHJvZmlsZS5kZXNjcmlw
dGlvbj1TcGVha2VyYDsgdGhlIGludGVybmFsIGRpZ2l0YWwgbWljcm9waG9uZSBub2RlIGhhcyBg
ZGV2aWNlLnByb2ZpbGUuZGVzY3JpcHRpb249RGlnaXRhbCBNaWNyb3Bob25lYC4gQmVmb3JlIGEg
bG9jYWwgV2lyZVBsdW1iZXIgb3ZlcnJpZGUsIHRoZWlyIEdOT01FLXZpc2libGUgbm9kZSBuYW1l
cyB3ZXJlIOKAnFJ5emVuIEhEIEF1ZGlvIENvbnRyb2xsZXIgU3BlYWtlcuKAnSBhbmQg4oCcUnl6
ZW4gSEQgQXVkaW8gQ29udHJvbGxlciBEaWdpdGFsIE1pY3JvcGhvbmXigJ0uIFRoZSBsYXB0b3Ag
dXNlcyB0aGUgZ2VuZXJpYyBIREEgVUNNIHByb2ZpbGUgd2l0aCBBQ1AgRE1JQyBzdXBwb3J0IChg
SERBL0hpRmktYWNwLmNvbmZgKSwgYW5kIHRoZSBETUlDIGlzIHNlcGFyYXRlbHkgZW51bWVyYXRl
ZCBhcyBhbiBBQ1AgY2FyZC4gVGhlIHJlbGV2YW50IFVDTSBkZXNjcmlwdGlvbnMgYXJlIEVuZ2xp
c2ggKGZvciBleGFtcGxlIGBDb21tZW50ICJEaWdpdGFsIE1pY3JvcGhvbmUiYCBpbiBgSERBL0hp
RmktYWNwLmNvbmZgKS4gVGhlIGdlbmVyaWMgSERBIHNwZWFrZXIgZW5kcG9pbnQgc2ltaWxhcmx5
IHVzZXMgYW4gRW5nbGlzaCDigJxTcGVha2Vy4oCdIHByb2ZpbGUgZGVzY3JpcHRpb24uCgpDb3Vs
ZCB0aGVzZSB1c2VyLWZhY2luZyBlbmRwb2ludCBkZXNjcmlwdGlvbnMgYmUgbG9jYWxpemVkIHRo
cm91Z2ggZ2V0dGV4dCAoaWYgdGhlc2Ugc3RyaW5ncyBhcmUgaW50ZW5kZWQgZm9yIHVzZXJzKSwg
b3Igc2hvdWxkIGRpc3RyaWJ1dGlvbnMvc2Vzc2lvbiBtYW5hZ2VycyB0cmFuc2xhdGUgdGhlbT8g
UGxlYXNlIGFkdmlzZSB3aGljaCBsYXllciBzaG91bGQgb3duIGxvY2FsaXphdGlvbi4gVGhlIGF1
ZGlvIGZ1bmN0aW9uYWxpdHkgaXRzZWxmIHdvcmtzOyB0aGlzIGlzIG9ubHkgYWJvdXQgdmlzaWJs
ZSBuYW1lcy4KCiMjIyBXb3JrYXJvdW5kCkEgcGVyLXVzZXIgV2lyZVBsdW1iZXIgcnVsZSBjaGFu
Z2VzIG9ubHkgYG5vZGUuZGVzY3JpcHRpb25gIGFuZCBgbm9kZS5uaWNrYCB0byDigJxIw7ZndGFs
YXJl4oCdIGFuZCDigJxEaWdpdGFsIG1pa3JvZm9u4oCdLiBUaGlzIGlzIGEgY29zbWV0aWMgd29y
a2Fyb3VuZDsgaXQgZG9lcyBub3QgY2hhbmdlIEFMU0EvVUNNIGZpbGVzIG9yIGRldmljZSBiZWhh
dmlvci4KCklzc3VlIFVSTCAgICAgOiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1wcm9qZWN0L2Fs
c2EtdWNtLWNvbmYvaXNzdWVzLzkzNQpSZXBvc2l0b3J5IFVSTDogaHR0cHM6Ly9naXRodWIuY29t
L2Fsc2EtcHJvamVjdC9hbHNhLXVjbS1jb25mCg==
