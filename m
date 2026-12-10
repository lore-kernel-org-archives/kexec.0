Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C7E606A327
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 11:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xji3FJ3b;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnEZNnmU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YgbWc6gJY1IwgD78nPkpcYgnCD51CWHUKYUze8XiCqw=; b=Xji3FJ3bcpeI7/Z5iD4ksjephT
	ECOU5g3DF+8Xnj7s1JFcx3Zaf6+JNRqe4q2iq1v++xeFHQaAgg0XQ1Wkf8FceAITPB5+xZOoay6Fy
	8mst97wtPZj98j2UdTA0wd8IWMmDokG7po81xam0SEaxWL0Sy1f1c9g5WePeypxxySXNxFh7zjHUB
	HD+6v7paTTih4vJE24plrTT0pZCh6v1owUZqTtXE/QmM18LagTXxfNjSDXniXL9IiNVKxc51YmwC/
	MTg6BrZrPkd+QWZLVqRny2Z3C3ecW4lQEIGkkYIxK/4jQSCYmQdE+hTNXRe0HZNqSA4sYFaxJ3Y7z
	Okpnxjvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcZw-0000000Epcp-34k4;
	Thu, 10 Dec 2026 11:44:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcZv-0000000Epcg-2JfL
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 11:44:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66A5F439D4;
	Thu, 10 Dec 2026 11:44:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F501F00936;
	Thu, 10 Dec 2026 11:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903089;
	bh=YgbWc6gJY1IwgD78nPkpcYgnCD51CWHUKYUze8XiCqw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cnEZNnmUjfKHoY+270JYHTtO9TEyP7GCrB0pMeu+7ky6d/XOiSyO3taNKyEij9SbR
	 45Zs0G4P42qTalhf5NkQc9HBN8YsxYcnQWV90U87it13FWC2RgGY+4geFOb/l+mMre
	 8kvz5SMhgxwY8z03RR7R/7Ol+AOTljtWzTaq7qDLfL33nhlMD6J2IM6PArg5dn+DCG
	 bfNjHclctnJINQbjtYd9+M9NVg2wzaey1R+a71BuOLXGux50kSIWfG/zyZU+qCQhaV
	 4xqI9+ODxphbk4p7hiYtA0/yjBD/3AdPI9xd/422/HZaTyWfzMYBtc5oZCrG7Fp4Ll
	 JrTowoNPVyppA==
Date: Thu, 10 Dec 2026 13:44:38 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Avi Kivity <avi@lists.scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Avi Kivity <avi@scylladb.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
Message-ID: <axqQpqETfz0db_qO@kernel.org>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Avi,

On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> KHO requires a bunch of memory to be migrateable. This conflicts with
> applications that preallocate and mlock the majority of system memory;
> they may start, but any reserve they leave for the kernel will be
> shared with this reserved movable memory, and OOM will not be far away.
> 
> Since distributions are moving to default KHO to enabled, add a way
> to back off without resorting to a lengthy system restart.

They really shouldn't. 
Which distros do that?
 
> Best regards,
> -- 
> Avi Kivity <avi@scylladb.com>

-- 
Sincerely yours,
Mike.

