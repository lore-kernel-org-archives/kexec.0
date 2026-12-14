Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62451606A687
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 01:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l1S+j8FM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKb6Xj6W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0+PZoYCAAMlV8IwjQF8wFYI5MKF/H727lE1uUK9oXWs=; b=l1S+j8FMTJcxL2
	f49B6FDP/1rvrvlt22GF0PSwPwP2Ko9bNJGWOHmK6ulSNiD9r7YOvdHZKzDPUeDCXfkqyVFxbAoqD
	NbcUnJr6VrGQFuPjTlkt2i1BKVDsAiIm6+ZSl8rggaxG0wzJJwr2XnkrcuXbQXgNf3Y/Vduz/9kR1
	HzKISHUcLdD2RdN7seWe/xrhcjw+T+3O4S2V4hdAPCstK4mpqc5U6lxvDKI5XbrOLtxT/n6jAu5gt
	wSOlKghsu5zAEtmQV4hGVLZn5RbQCFM0NAjVf6Jk0atPys/bmrW0uEi3CpiARYZKK71rV8PE/EQ/0
	U1JzWsXOitieW8JZtrjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugM-00000005w4c-0HTu;
	Mon, 14 Dec 2026 01:16:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugK-00000005w3G-3nBy
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 01:16:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36D7744886;
	Mon, 14 Dec 2026 01:16:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C23D1F0156D;
	Mon, 14 Dec 2026 01:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211008;
	bh=0+PZoYCAAMlV8IwjQF8wFYI5MKF/H727lE1uUK9oXWs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TKb6Xj6WS11bFuqObGoxyKz1rshg/DEmqfMPgHZfHdbwnsbU6q+1Hjz2TRmD9AI0C
	 XFk8z9yJz245iA1o9iOHhxg5Z9/A3lpulTLITjDzymSYeJ6iU1tqkpX52/XQBFADvZ
	 Fg/JyKUCqGK+nJn21odmhYUKh1uMTgnoCVgM5ve75HW/GU45duL9JNwXAFKTp4+R53
	 2PUj2Fz4/uRojlyvHoI3f0kXtOMytKPmYOXWg6Sz94VfXl3tZ/j1ZJoTpEq49zeXWl
	 ExFvWLqpE4hExVyO7/dvReqL7qDlhKaXNV8GYnxlpMiG7lv94rotSq95Cqtvvu90KR
	 jqwTd9Pok5TOg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 13/18] selftests/liveupdate: Test which tmpfs files
 can be preserved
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
In-Reply-To: <20261123233924.3970932-14-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-14-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099444.2127881.15814238055796055059.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=721; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=hW7VJKW4HnLFl8Fb5Hb7UjthweZRcM0BA/2x4IxmSfQ=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N1174ub5BrjZfuA+RqPtc1Du0mqPKw9qZFS
 LyulJdVYrCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdQAKCRC7dyhM23N6
 3sIBD/42F0dorX7ZOzwXB3uQi32rbh6xYerWK6iSD8QOml/kPjPSBwFWSVf0cLEs88XdYBqpU1O
 RsZ6VnYQY0pu6A4KaGYxl4lcEBlwhlqzFfux3hp5iMnRs9fxra+MIYWLBtKc0AfLhyA5He8GUOw
 rmTWIhTpGLAtfZSgSMezc52rsJkjZJYWH0uGcIRnoofbpuhImIcsNzo6qHumBVpuXm8yTwc5HO/
 QrnQVAcp7MXpeqENuo6TOlesP5wA61mDUy/q31+90YPGdQGvPifmfv03T39yUjayhkHodMG/u+O
 rCatvP6SVeHrqyG5qoZ5eVbqoM5haJI0eqqQ2c8/O5H97/ZaJwsQn3EPWwDTCDeQYjX78hsMzSt
 8XZV0e4HuclDnykT3qvLLwxHO+FmxW639mvzrpcB1fo/+sFs0FxArdMOO7YAOH9HGjn2bRyhXNO
 +5bIFODEGdJ5umsu/Lx0yBYM/xSFUAFTBBG9wAlBO9jOOpIArB88D0Fp5MYur8Rzfu+64P7V3yn
 E3mpOx/EyZc84BaOnX1fk776kPndqY9Jn6hEncEvh/hKx9JHA1W3FxXgaiYyMF4CftPe08TXMXj
 G/MGQ8Cc6sNuaqdeD3HAnTdZkf4HvZKBgE+E+H/H6mkMG3s6mh+IF+VLmOI0XgaSq5i6W4bNCTg
 Yh+6Vefik/QRtBA==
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

On Mon, 23 Nov 2026 23:39:18 +0000, David Matlack <dmatlack@google.com> wrote:
> Add tests to liveupdate.c for the checks done when preserving a tmpfs
> file: A file can be preserved through a read-only fd, but not a
> write-only fd. Preserving it requires permission to write to it, except
> for the owner of an immutable file or of a file on a read-only
> superblock. Append-only files can't be preserved, and files can be
> preserved through a read-only mount. Also check that operations that
> would change the size of a preserved file fail with -EPERM until the
> file is unpreserved, while reads and writes within the file work.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


