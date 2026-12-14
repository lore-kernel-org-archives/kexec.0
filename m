Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11B0606A33F
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 01:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fnwh3KLQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6HSDrXh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LZv+yMHHiipm0QDKlAaHz6RmzpcoNbdiAdRmArKAnM8=; b=fnwh3KLQq4SIE+
	P5kh/Wlv09WzDxO6OxHsx8LwcX4hspWY0sZkYQKF/DFzMeN2hqXzn8KV3KAG/e1QjwJOAlNv1RRiK
	FnEKoYvfPFFnmy6w5wYVQPT4hP1HhBTbGvg6SOTyW1Gf6u7RzDbQLvSqM/n+xzXLa9VLxXljQ6QRu
	/q/9Kc0GShiUb5fIki1TYio3HYOXmCeNQhICAuQP1t/iWUXesA14EXkNP2ajlVH99d8lSPbDZoIVW
	CaJ4Qb8SoM9Yreh4EzB8H4zUY+CLUJgKgE8Iv/U1Wep6YgpHEEEWNHHtuIg17+yYNZZTLlNkiW1Ys
	LHuJjjP2lKjdq9guzlUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugJ-00000005w2X-2EBX;
	Mon, 14 Dec 2026 01:16:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugH-00000005w1v-3Syr
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 01:16:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BAAB460267;
	Mon, 14 Dec 2026 01:16:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83401F01564;
	Mon, 14 Dec 2026 01:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211004;
	bh=LZv+yMHHiipm0QDKlAaHz6RmzpcoNbdiAdRmArKAnM8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=R6HSDrXhwL06jmZG4r/XsJ77BwKR7bycVJdwggfwcZ15ftufOS2DY9agO0M63X3lL
	 4mHQQwO0CkUDsSkWODUdjCbI1fk98nSdbUKhniuyLUbcCtdNKfWumC+jQmchcsuhTd
	 oI0ub1PoNvObf/757TSZdRd4KLHWeZ9wSVJ+8sDM0CTjpbcpbkh7FECJdpbh+D7Z6G
	 yPLFvPpCuF6pRRC5AeTRkahxPGAK8i+nuDo7sfScfJ5zs0/GFjIuWHrwGPvrEe9BIZ
	 GEINPQ1TqXEvbGKjKWb+eIlhJ+h0jWiJxzOS2qr3hjG9VEnzsuputIUCxn0EjP1s9i
	 B5S45HoCVNs/w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 07/18] liveupdate: Add helpers to track the files
 that LUO manages
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-8-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-8-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099443.2127881.14459294735711277437.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=571; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=DKwyLSK/EiZHI1PSK86BOe3n0uxOlJksqMh8wo5r3+o=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N1zdlMnuOkmIZjGxXSK6U86JWRKK526fgiF
 jmxiF4NmHiJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdQAKCRC7dyhM23N6
 3kVBD/0YUd16ct1WiXRMPODEm03UnJm6CAv/E5VvB9YXVWQhBalUTZ/cPs8nSFcYrcXLNVsx7y6
 Ss94lShj5G18UUmQwxnXgE8v1U99Zmiyw1c3Ah2he9UBTFlyKFHV9560iU2Ixb8FM49wFNrubqb
 9lOiLnt8jMytpKUM2LwMe4cpot1zfHPFz2PGuULyj6WkoP43PYf9GIRC2qgRkn9ZrDoRQ7Y7Zhy
 9+YIujOPHKVoNVLZFHT9YMwfhrnPR2/qivNO1uj089HFpJly0Ft6ed0ud/Q88Pze0KIbN/TeZdT
 UoxHQLPbwyxLxMRmcvFQ67DQgGrZq5p3YM032SYdZTEzDrOhXM3F+pXaisRNCmvpVtg/HJa9jdk
 s76RuvGlqQ8gVn7s7KC9hFsTOJXiBDEwVyIpf7GvHSQQwKvawR0LCgaIxI+CIsFZqPaMUEmpgFl
 WOynvLlCGDRwFqlXajbE9+mI3t3Nb9A/zzcuKYP/RE2tNJ3TK5dSSa4nRKKPxeu96SIkk1pueC1
 zIO2OalnirPH22/tSIAdM9B3wPFIbkJngJH2D3r6cafxsjhadp6UYBYVrkE01xWfaXinNq+nwD2
 ad5kKLo3u906wDqEodjZgRBn7eb+3e+257+zcGozLA5J91flYbHP/4XXDBnw9fCAdjuDU0CdWCj
 gF8Q8dRSy33VaTA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 23:39:12 +0000, David Matlack <dmatlack@google.com> wrote:
> Add luo_track_file() and luo_untrack_file(), which add a file to and
> remove it from luo_preserved_files, and use them instead of open-coding
> xa_insert() and xa_erase() with luo_get_id() for preserved and retrieved
> files.
> 
> The next commit lets file handlers make LUO track the file they retrieve
> into, which adds more users. The helpers keep the key and the -EBUSY
> behavior in one place.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


