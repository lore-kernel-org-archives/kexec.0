Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB2260A2624
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 01:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jxr3C/Nr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRTQ4jUM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wqSs/JLysSJsPX58SPOV5cCqFrjBiprva/V4NjFvLbg=; b=Jxr3C/Nr7pxyGS
	3GDWvq7RCj8Q1+/wHvuK8bVJDbf1dWZPhO7obJKVCsIInsVf0Wzq7x08dXQ9Spkut8e4uaXsf5d5/
	jwG16wzu82zUxA3tgJAA2izU8NZUjFa/X1RZ/7IX6MkswlxBZg+WImrQIl25onjOUOUKwwGFixSsf
	4XmyDXPaSZn8I6rec//mnqmY/szvwrshAOCXAH30RtdD/ojodjxUszs+IYUNTJUOzyaQmzUT4cSbO
	h7hNFT8g2J1hh0paVNcxT2I7isd/sKS5ERC6/9MTz+/zXEZS/Ew02l3HzF45TXxObKh6PR22j4zph
	K0jg1mtGgMdt6x1bL+hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugS-00000005wCh-48X1;
	Mon, 14 Dec 2026 01:16:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugR-00000005wB1-3Zbp
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 01:16:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 995B543DF1;
	Mon, 14 Dec 2026 01:16:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B3D1F01567;
	Mon, 14 Dec 2026 01:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211015;
	bh=wqSs/JLysSJsPX58SPOV5cCqFrjBiprva/V4NjFvLbg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KRTQ4jUMi/hLWhIJRmf6jLyGKUScV/pFUAacIWtSyUM3gW3yqAQmH2J2jMpIJnRCq
	 US+vgI86+WpH2A2UolYy2pU5xz3WnLkoF+qNQl6yAbvYkiD0WViDk2r/Uc3pzJ2gTd
	 WZQ/MetDwubHzNcUmLwMywE9Gfa8MDiy2ppIusJ6Wp2KwLIdPD/vwAk3KeT6k6YoXE
	 gbkVvrLCmXBW0RGQHq4mnsMURSYouSyXaqSwzdZpu9Sahxfj6yPbPwkkmGynhNtoIP
	 BuztAuP/42/DSMBY7BltWO3tOEYglS8BU9r9gQsVQGwDz6v0zx1kqMStaEJGNwwDL5
	 RZUQI11fJxWWw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 17/18] selftests/liveupdate: Test retrieving tmpfs
 files preserved read-only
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
In-Reply-To: <20261123233924.3970932-18-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-18-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099447.2127881.794140607603278361.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=645; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=E4KsfFVIC3QsnhssDe1yNuNnfP9C4TLBRajU/vWF+Gc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N3tZLX0MNT3Rr+/r9vIJCxwGJO7H5WsolUU
 W5uG0bVUKWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdwAKCRC7dyhM23N6
 3gJeD/9x1lCfU7AS72zpqCqKqqTnVcAtVyaNA1pjZ+kCNlccB3ZKh8etgkii1HLfVSE+ninuCkC
 UPtjeR1sNwMBwSBJ4HXzy3D0Xvpkqc2LqfVjocyjNVIFpOKQWD/vSQczODYWQjlnTKVS076/jij
 YJuZp8U8mBzGluXxzixN7FXnpfAVI5kHIWNZZh0gmV/AbFonTCYg8m10nzct8G47bACItGpGlMu
 86iua7xxbNHjTqJxZsP0Bjx9wKCUTvZpDizjeC977eXpPRBMor80edm3HlhEc0LhqzS1ZuLiX4M
 xXoi4sYyoDxz19ND7ZaB942UAYOC49kxgy7nzD7IlflADj0ANzngPtWurWVX0t9bzob2PoLBgcH
 FC/kaN9YJwgELkvEbTIvLHVojpK8pruDREiZ1rL0KpQn3VgLS5Fid1Z1cNPKPX7benfFQnVZelh
 zMC6RUc5Hespl00DfrA0K75YGkxn38FcjyiZXccMQ/8mCYL0lAJEzw7id3tZhm7jmVAtD7s55dy
 WrKMDosqst8yg6c73DWmw0lSYzEuaYk8nhcC+t/YSHpMRZZBeGZjYt4ZYKR5JmvNtSeTKMQK6Fv
 gedueHTH5IVSnnmFfDAmg8p9zWm3ZFjV3OBDJezSFpiMlEEIuw/E8Tykn0UYn5jf/9YI3hWUlm4
 fozgZye5fZjCZiw==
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

On Mon, 23 Nov 2026 23:39:22 +0000, David Matlack <dmatlack@google.com> wrote:
> Add test cases to luo_tmpfs for source files preserved through a
> read-only fd, through a read-only mount, on a read-only superblock, and
> immutable files. Each of these cases except the first also preserves a
> sparse file, whose holes are filled when it is preserved. Check that
> the files are retrieved with their contents. Also check that the size of
> a preserved file is frozen, even when the file is opened by its path,
> and that writes within the file are preserved.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


