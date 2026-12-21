Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6946606A683
	for <kexec@archiver.kernel.org>; Mon, 21 Dec 2026 15:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jTz0qI7u;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wY6Ogi4O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=958HmutWpf4bNZgwy/w3nuSW1miWrAGq3wpnIQJaw8M=; b=jTz0qI7uqduzcE6tDcnu3kP8iR
	ZDQTZ/mD+KBnglYBVcax4uqTLYWqVCJpH/iJyh1HhHSA+2x6uTEn02I3ozyRRSxy6e2YQcBW6QNoM
	7rArJkikSdG2cm9KOJp1aBJmyT3iVR556aQrEPUlIEtJMvg7Z5UK1rF+kFnCwtDH8qkDdJIjmdItr
	oQjg4nvxf6GnTjum7PSRQv28n8eojxzTAoMZCmRa7D361CFReW+/hWqPpKVjWSCMrvH/8+gU7J6ga
	lPqvNTzjnrwkENHY13h9kESJleVxzrrIcZ4hrqbTEEK2mE7DwWeroz2K1CmTSHx9d1ZBxKbe4ZKEY
	nIgcWIDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfev8-00000008Kpk-1O6t;
	Mon, 21 Dec 2026 15:03:26 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfev6-00000008Kp7-1JhD
	for kexec@lists.infradead.org;
	Mon, 21 Dec 2026 15:03:25 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so40861635e9.0
        for <kexec@lists.infradead.org>; Mon, 21 Dec 2026 07:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865402; x=1798470202; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=958HmutWpf4bNZgwy/w3nuSW1miWrAGq3wpnIQJaw8M=;
        b=wY6Ogi4On8Rz8QBK4guT9Ht+QF1Lscf/9p1ItYRbqfxQ6LQ1f2MnxKb0OIv2AwCrxs
         /dwv3dYZJaAt8rWGaPfWIOm/nFy2qu80uO5U+vuG9e6GNP7top0ibQ+U5aWAZESHNRqG
         ZgGQJyH6QA09steC81lyXlAINMhkELgpmjcz4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865402; x=1798470202;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=958HmutWpf4bNZgwy/w3nuSW1miWrAGq3wpnIQJaw8M=;
        b=pQ4DCloGyvLo2l3Ll81V7z4wIHKNenZEa0ahvd4LhIlBHBcW8Y6wsA4KksOcN34ZLj
         fKT0ykpHmrRX54j+eVI7Esuuml+WMl/juJ8d3pmTVU3KGmUwuf2rzMmd5C7goqyiiHHC
         c4opzSaGbAgATO46+n6aYvJCOj8gRQoT2dXKpw2Us2rkkm3Jy6LyRetmzJQ3/Vgv1aw8
         oEGAhm6ECCadqN/GJmx5UQUrmBYpVIWxWzerOYfLIqOLBT1FGaV8kX/FZhnBoMsRIENM
         A3H7wcKVfhh7K3Av15sUT8SCUQuLl/FJwvXWnvKdynzxs4a43LTaPB16ooFgqbaiX93R
         38kA==
X-Forwarded-Encrypted: i=1; AL+hErFIRA1jwUpzcQ6o7MAM8ocA5ZCnQxCfG3Uq+QcPMrUfaOZdA8ofsFdMlnhUitdEEKbArKBdag==@lists.infradead.org
X-Gm-Message-State: AB4q+uEmtMIJjkIPfT0yR8Evm3RTPzv1RbtmSv8eF0i3sNhEjNYtNxgV
	wpXZZFXsDU62Yjeb5kKMnAU/CaIELhKZdGlMfu+hFo2V7KP2viNwC40H8WyzcA6gAyQ=
X-Gm-Gg: AZFdTZer1GEZoZWSGAYyKRipPwnRSJvG29l6oY70gq24q005Ea8DN4EsZfidSNpmAkH
	6BcBo+edLTFcAM3RaUwDXkqJeaFOPJ5iaC9D11Yw0oJh7Z2Ghr+sRVfM4/Dd9WL+5NRNFG2XV99
	iYex4/qxgASBZRkMUatkEAliFqaPNQpvHqc7rPJTJCWfGpVSarw/hX+NS2etn47XqQ3b/HXRyX/
	ty0jsoyup2PtBDUWlTMm9fx16Rv0GOiYpruyPoYLXmEugrYyVSuT1Ilo5KXG9ZVU5yGfRa9cYPx
	i0TX08zkAb9wi5EkhhHxoznW9/1pTfpRAYgr3oReTUFRRxj2x1amAdFI93V5vneS0eSF+DPSbsH
	D8FJPQJzbIWE38WBKaujoUkAx5Jwuj5AMTfri8dyESaua7DAxZ082S0RgthiPHyw0Nv6nPIOmya
	+Gn0PnYxGgogFyGQDgdonV/UuF+FFpvvK0cB0EDdcURCMYyN6tsO3KgHsGQbvsigHyHsUPLaSeP
	VYG5K0BnKmrYsQmUef8bf9GsYX87UHaiBwAZgSegcC3O7Oy1OKtN3FU4u7+WUJfrsyCrsfgJLDd
	uj2ps34drnALq7HmtPUkQkkOBjVKxcmC29cauWhHtWT0miL3/gDXk/851EjO8GGQXP9dwHPLdz7
	wOl+sI3Gitdv890Eb4XqTBYxL59293dFT8AhVGFWQkoBZ9MjN+9kzrHfHEGBfoGJVJ3VPimTdYY
	EtO9gZo0d1NddzJwY3+vcVbP13t5wGD8kuip1PacpISQlJUm7pLtlX8XsxAnGurebkDyi68uL4V
	lgDzgN/qg==
X-Received: by 2002:a05:600c:3acb:b0:4bd:c1f8:d00 with SMTP id 5b1f17b1804b1-4bdc1f80e5dmr58386755e9.26.1797865402518;
        Mon, 21 Dec 2026 07:03:22 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm63618125e9.13.2026.12.21.07.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:03:21 -0800 (PST)
Date: Mon, 21 Dec 2026 15:03:19 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Mukesh Pilaniya <mpilaniy@redhat.com>, kexec@lists.infradead.org,
	kernel-team@meta.com
Subject: Re: [PATCH] memblock: keep KHO preserved memory out of free range
 walks
Message-ID: <ayk_t3nJwXeXdOU1@chrisdown.name>
References: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
 <ayPp0TtJqktNFyEa@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayPp0TtJqktNFyEa@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_070324_382181_627D1AA2 
X-CRM114-Status: UNSURE (   7.60  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Thanks for the review!

Mike Rapoport writes:
>I don't like this.
>I really hope we can hide these details inside memblock.c.

Fair enough :-) I'll keep all of it inside memblock.c for v2.

>As I said in another thread, I'm not sure calc_nr_kernel_pages() should
>rely on for_each_free_mem_range() at all.

Makes sense. That hunk is only there so that the hash tables don't come
out smaller on a KHO boot, so if your cleanup gets rid of the memblock
scan then it can just be dropped.

I'll send v2 after the merge window.

Thanks!

Chris

